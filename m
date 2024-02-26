From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: init taggedSubmodule
Date: Mon, 26 Feb 2024 19:19:11 +0000
Message-ID: <254790.c1965040917@nixpkgs.nixlore.dev>
In-Reply-To: <254790@nixpkgs.nixlore.dev>
References: <254790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254790#issuecomment-1965040917
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll respond to [this comment](https://github.com/NixOS/nixpkgs/pull/284551#issuecomment-1935545111) by @Ma27 from https://github.com/NixOS/nixpkgs/pull/284551 here, since it's more relevant here:

> Just for the reference: this [attrTag] is not a substitute for all use-cases of `taggedSubmodule` though: for instance, in Nextcloud you have e.g. the option `dbtype` and if that's `sqlite`, `dbuser`/`dbpass`/etc are invalid whereas it is required for `dbtype` being `mysql` and `psql`.

I'm not really convinced of that being a good type design. If we compare it to structs and enums in Haskell/Rust/Swift/..., using `types.attrTag` from https://github.com/NixOS/nixpkgs/pull/284551 for such a database type would be:
```nix
# Type
attrTag {
  sqlite = submodule {
    options.file = lib.mkOption { type = path; };
  };
  mysql = submodule {
    options.host = lib.mkOption { type = str; };
    options.user = lib.mkOption { type = str; };
    options.password = lib.mkOption { type = str; };
  };
  postgresql = submodule {
    options.host = lib.mkOption { type = str; };
    options.user = lib.mkOption { type = str; };
    options.password = lib.mkOption { type = str; };
  };
}

# Values
## Valid
{
  mysql = {
    host = "...";
    user = "...";
    password = "...";
  };
}
## Invalid
{
  sqlite.file = "...";
  postgresql.user = "...";
}

# Usage
## This function doesn't exist yet, but should, it's very easy to implement
lib.match value {
  sqlite = { file }: { /* ... */ };
  mysql = { host, user, password }: { /* ... */ };
  postgresql = { host, user, password }: { /* ... */ };
}
```
And the equivalent in Rust:
```rust
// Type
enum Database {
  Sqlite {
    file: File,
  },
  MySQL {
    host: String,
    user: String,
    password: String,
  },
  Postgres {
    host: String,
    user: String,
    password: String,
  },
}

// Values
/// Valid
MySQL {
  host: "...",
  user: "...",
  password: "...",
}
/// Invalid (compilation error)
Sqlite {
  file: "...",
  user: "...",
}

// Usage
match value {
  Sqlite { file } => { /* ... */ },
  MySQL { host, user, password } => { /* ... */ },
  Postgresql { host, user, password } => { /* ... */ },
}
```
Note how this is effectively a direct conversion. `types.attrTag` aligns with `enum` and `types.submodule` aligns with `struct`.

If you want, you can also introduce a variable in Nix or another type in Rust to share the field definitions between MySQL and Postgresql:
```nix
# Type
let
  uri = submodule {
    options.host = lib.mkOption { type = str; };
    options.user = lib.mkOption { type = str; };
    options.password = lib.mkOption { type = str; };
  };
in
attrTag {
  sqlite = submodule {
    options.file = lib.mkOption { type = path; };
  };
  # You can also do `mysql = uri`, though that would be more trouble if there's a field specific for only one of mysql/postgresql
  mysql = submodule {
    options.uri = lib.mkOption { type = uri; };
  };
  postgresql = submodule {
    options.uri = lib.mkOption { type = uri; };
  };
}
```
Or Rust:
```rust
// Type
struct URI {
  host: String,
  user: String,
  password: String,
}

enum Database {
  Sqlite {
    file: File,
  },
  MySQL {
    uri: URI,
  },
  Postgres {
    uri: URI,
  },
}
```
---

In comparison, assuming I understood it correctly, using `taggedSubmodule` as introduced here, would look like
```nix
# Type
taggedSubmodule {
  types = {
    sqlite = submodule {
      options.type = lib.mkOption { type = str; };
      options.file = lib.mkOption { type = path; };
    };
    mysql = submodule {
      options.type = lib.mkOption { type = str; };
      options.host = lib.mkOption { type = str; };
      options.user = lib.mkOption { type = str; };
      options.password = lib.mkOption { type = str; };
    };
    postgresql = submodule {
      options.type = lib.mkOption { type = str; };
      options.host = lib.mkOption { type = str; };
      options.user = lib.mkOption { type = str; };
      options.password = lib.mkOption { type = str; };
    };
  };
}

# Values
## Valid
{
  type = "mysql";
  host = "...";
  user = "...";
  password = "...";
}
## Invalid
{
  type = "sqlite";
  file = "...";
  user = "...";
}

# Usage
## We could also have a more convenient `match` function, though it's not really necessary
(value: {
  sqlite = { /* value.file */ };
  mysql = { /* value.{host,user,password} */ };
  postgresql = { /* value.{host,user,password} */ };
}.${value.type})
```
In Rust, this would look like this:

Rust:
```rust
// Type
enum DatabaseType {
  Sqlite,
  MySQL,
  Postgresql,
}

struct Database {
  type: DatabaseType,
  file: Option<String>,
  host: Option<String>,
  user: Option<String>,
  password: Option<String>,
}

// Values
/// Valid
Database {
  type: MySQL,
  file: None,
  host: Some("..."),
  user: Some("..."),
  password: Some("..."),
}

/// Invalid (runtime error!)
Database {
  type: Sqlite,
  file: Some("..."),
  host: Some("..."),
  user: Some("..."),
  password: Some("..."),
}
/// Invalid (runtime error!)
Database {
  type: Sqlite,
  file: None,
  host: None,
  user: Some("..."),
  password: None,
}

// Usage
match value.type {
  Sqlite => { /* database.file.unwrap() */ },
  MySQL => { /* database.{host,user,password}.unwrap() */ },
  Postgresql => { /* database.{host,user,password}.unwrap() */ },
}
```
The `value` here is all jumbled together between all the variants, making it non-obvious which fields are required/provided when such a value is defined/used. In Rust this is the equivalent to having to wrap/unwrap values and therefore runtime errors.

This is also the reason why it's hard to render documentation for such a type.

Furthermore it's also just less elegant and harder to implement correctly. This reminds me of null pointers or `union`s in C.

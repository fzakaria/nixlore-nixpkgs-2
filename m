From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RFC42-style options that default to unset, to have no attribute in `config` despite option
Date: Tue, 08 Feb 2022 11:27:50 +0000
Message-ID: <158594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158594
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When defining an option in an RFC42-style free-form settings module, say `settings.foo`, the module system always creates a `config.settings.foo` value containing the default value.

Some configuration formats require that `config` definitions are omitted in order to get the default behavior. Filtering those out of the `config` is unpleasant at least and as far as I know we don't have a standard solution for it.

We could add a `mkOption` argument that has the effect of producing no default value and no `config` attribute when no definitions are present for the option.

This will allow us to simplify modules that need to elide unset options and it lowers the threshold for defining options within a settings module, improving documentation and merge semantics.

### Notify maintainers

@Infinisil

### Additional context

This idea has come up in #112494 as well, but I'm not convinced that it isn't feasible.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158594

From: "telent" <telent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yarn2nix generates invalid hash when yarn.lock has multiple algos for a package
Date: Fri, 28 Oct 2022 17:08:23 +0000
Message-ID: <198312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198312
X-GitHub-Login: telent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm working with come proprietary code with a yarn.lock containing the lines

```
date-fns@^2.24.0, date-fns@^2.29.2:
  version "2.29.2"
  resolved "https://registry.mycompany.io/repository/npm-proxy/date-fns/-/date-fns-2.29.2.tgz"
  integrity "sha1-DUs9Dz3/D5IIIKBwkg8NlmLFGTE= sha512-0VNbwmWJDS/G3ySwFSJA3ayhbURMTJLtwM2DTxf9CWondCnh6DTNlO9JgRSq6ibf4eD0lfMJNBxUdEAHHix+bA=="
```

yarn2nix creates this syntax in yarn.nix

```
    {
      name = "https___registry.mycompany.io_repository_npm_proxy_date_fns___date_fns_2.29.2.tgz";
      path = fetchurl {
        name = "https___registry.mycompany.io_repository_npm_proxy_date_fns___date_fns_2.29.2.tgz";
        url  = "https://registry.mycompany.io/repository/npm-proxy/date-fns/-/date-fns-2.29.2.tgz";
        sha1 = "DUs9Dz3/D5IIIKBwkg8NlmLFGTE= sha512";
      };
    }
```

which as you can see has extra cruft in the `sha1` attribute that causes nix-build to fail


### Steps To Reproduce

Haha, I wish I could. Installing date-fns from npm doesn't do this, it may be something weird introduced by our NPM proxy. Nevertheless. it appears to be valid syntax per https://github.com/yarnpkg/yarn/pull/5042/files

### Expected behavior

The generated file should contain an attribute containing the value of one of the supplied hashes. Preferably the one with the strongest algorithm

### Notify maintainers

@moretea

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198312

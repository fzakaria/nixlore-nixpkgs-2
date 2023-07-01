From: "talbergs" <talbergs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove the `dontUnpack` flag from `mkDerivation` and make `src` optional.
Date: Sat, 01 Jul 2023 16:11:49 +0000
Message-ID: <240940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240940
X-GitHub-Login: talbergs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
#### It's silly to have `dontUnpack` - the `src` clearly is just optional - if `src` exists, unpack it, else don't.

It is bug in user-API, thus **the user experience**, also this adds _unneeded cognitive load_ and even confusion.

### Steps To Reproduce
Just see this nix expression snippet.
```nix
mkDerivation {
  pname = "idk";
  version = "0.1.1";
  # src = ./.;
  # [dontUnpack] A flag that allows to comment out the "src" field.
  dontUnpack = true;

[..]
```

### Expected behavior
The `dontUnpack` flag is does not exist in `mkDerivation` and `src` is optional.

### Additional context
It looks to me that this configuration `dontUnpack` option is just giving user a control over nix execution flow - instead this should be cleaned up since we offer user a stable and complete **system** instead of asking (or allowing) user to "do it yourself" in choosing what execution path the build process shall take. Sincerely,

### Notify maintainers

@ncfavier

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240940

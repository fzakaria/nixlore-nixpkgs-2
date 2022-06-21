From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox: Improve detecting signing requirements
Date: Tue, 21 Jun 2022 00:31:30 +0000
Message-ID: <178390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178390
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox 61 started to enforce signatures for add-ons and since commit d031843a1eee244172570c64c9e238641563e68e, we get an evaluation error that recommends the user to switch to Firefox ESR.

This isn't an option for everyone and as I also pointed out in the [pull request](https://github.com/NixOS/nixpkgs/pull/133504) introducing the above commit, I've been building Firefox like this:

```nix
let
  firefoxNoSigning = firefox-unwrapped.overrideAttrs (lib.const {
    MOZ_REQUIRE_SIGNING = false;
  });
in wrapFirefox firefoxNoSigning {
  nixExtensions = ...;
}
```

However, this only works after manually modifying `nixpkgs` (or copy & paste `wrapper.nix` elsewhere) every time I want to have a new Firefox version. Of course, this gets annoying and tedious after a while, so this motivated me to properly fix this to not only check for an ESR version but also check the value of `MOZ_REQUIRE_SIGNING`.

Note that I'm using `toString` here to check for the value because there are several ways (`false`, `null`, `""`, ...) to set the environment variable to an empty string and `toString` makes sure that it really is the desired behaviour. I specifically checked the Firefox source and also tested this with multiple values and only building with `MOZ_REQUIRE_SIGNING` set to an empty string seems to work (no `0`, `false` or other variants).

Additionally, there is another method to allow unsigned add-ons, which is by using the [`--with-unsigned-addon-scopes` configure option](https://bugs.archlinux.org/task/63075). Unfortunately, this does not work with `nixExtensions` because we don't have (or want) a central directory where those add-ons reside.

Since `nixExtensions` disallows manually installing add-ons, setting `MOZ_REQUIRE_SIGNING` to `false` is safe in this case.

Cc: @Luis-Hebendanz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/178390
base-commit: b404c4ae49b0707a55e9afdeb3653cc2487d69cc

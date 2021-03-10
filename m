From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php80: fix on darwin
Date: Wed, 10 Mar 2021 09:45:34 +0000
Message-ID: <115487.c795164840@nixpkgs.nixlore.dev>
In-Reply-To: <115487@nixpkgs.nixlore.dev>
References: <115487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115487#issuecomment-795164840
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that output is cut off, unfortunately. I guess it's saying `ext/opcache/tests/revalidate_path_01.phpt` is failing, but maybe some others tests are too? Also not sure if maybe the build logged a specific error message for the test failure. (Not sure why nixpkgs-review doesn't pass `-L` by default, or have some other way to preserve the full log.)

The other thing I noticed is `--option build-use-sandbox relaxed`. I tried to do a build with that option, but I'm on Big Sur and it appears sandboxing is broken here:

```
nix-build --option build-use-sandbox relaxed -A php80
these 3 derivations will be built:
  /nix/store/99m7v19iykz3d145aq3dfa7ldk6d80xm-php-opcache-8.0.2.drv
  /nix/store/rib10rmkd8417a1n6cl08axp2p43qbah-php-extra-init-8.0.2.ini.drv
  /nix/store/7zjcai94pqfmw4yn73gczh7gnyxwd8kc-php-with-extensions-8.0.2.drv
error: getting attributes of path '/usr/lib/libSystem.B.dylib: No such file or directory
(use '--show-trace' to show detailed location information)
```

(That `libSystem.B.dylib` doesn't exist on disk anymore on Big Sur, but appears to be coming from `commonImpureHostDeps` in nixpkgs, I think? I can't change that without doing a full rebuild.)

But for the `revalidate_path 01` test specifically, it seems to create temporary directories with some files, then test requests through a symlink, ensuring that opcache invalidates when the symlink changes. Skimming the test code, it doesn't look like it's doing anything outside the temporary build dir. So unsure how it would break with sandboxing.

I'm a little stuck here, because I have no way to reproduce this locally. 😕

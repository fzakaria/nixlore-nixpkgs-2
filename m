From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libreswan: Unbreak the package
Date: Sat, 24 Oct 2020 11:41:40 +0000
Message-ID: <101543.c715902965@nixpkgs.nixlore.dev>
In-Reply-To: <101543@nixpkgs.nixlore.dev>
References: <101543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101543#issuecomment-715902965
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While we are at it:

I tried building libreswan on darwin and got the following error:

```
$ nix-build -A libreswan
error: Package ‘iproute2-5.8.0’ in /Users/user/nixpkgs/pkgs/os-specific/linux/iproute/default.nix:48 is not supported on ‘x86_64-darwin’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```

We should probably remove the darwin platform:

```diff
-    platforms = platforms.linux ++ platforms.darwin ++ platforms.freebsd;
+    platforms = platforms.linux ++ platforms.freebsd;
```

Edit: I found iproute2mac but I can't test right now if it works or not.

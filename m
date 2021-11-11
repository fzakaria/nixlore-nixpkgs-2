From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/gnupg-ccid: init udev rules
Date: Thu, 11 Nov 2021 00:34:02 +0000
Message-ID: <121085.rc747115049@nixpkgs.nixlore.dev>
In-Reply-To: <121085.patch.58a85eb2224d@nixpkgs.nixlore.dev>
References: <121085@nixpkgs.nixlore.dev> <121085.patch.58a85eb2224d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121085#discussion_r747115049
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/gpgsmartcards.nix b/nixos/modules/hardware/gpgsmartcards.nix
> @@ -0,0 +1,37 @@
> [...]
> +  # gnupg folks advised me (https://dev.gnupg.org/T5409) to look at debian's rules:
> +  # https://salsa.debian.org/debian/gnupg2/-/blob/debian/main/debian/scdaemon.udev
> +
> +  # the latest rev of the entire debian gnupg2 repo as of 2021-04-28
> +  # the scdaemon.udev file was last commited on 2021-01-05 (7817a03):
> +  scdaemonUdevRev = "01898735a015541e3ffb43c7245ac1e612f40836";
> +
> +  scdaemonRules = builtins.fetchurl {

```suggestion
  scdaemonRules = pkgs.fetchurl {
```

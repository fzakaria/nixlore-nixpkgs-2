From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry: remove multiple outputs
Date: Fri, 13 Aug 2021 08:11:20 +0000
Message-ID: <133542.rc688328565@nixpkgs.nixlore.dev>
In-Reply-To: <133542.rc688076712@nixpkgs.nixlore.dev>
References: <133542@nixpkgs.nixlore.dev> <133542.rc688076712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133542#discussion_r688328565
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trezor_agent/default.nix b/pkgs/development/python-modules/trezor_agent/default.nix
> @@ -10,7 +10,7 @@
>  , semver
>  , setuptools
>  , wheel
> -, pinentry
> +, pinentry-gtk2

The converse is equally strange. I don't think many users will care about the choice, as long as the choice between graphical and terminal was made appropriately.

> to be used

I agree that `pinentry-gtk2` is too specific here. With other packages, we've used the generic names in the parameter list and added the specific implementations in the `callPackage` arguments.

```nix
callPackage x { pinentry = pkgs.pinentry-gtk2; }
```

From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Electron updates
Date: Tue, 01 Sep 2020 18:03:40 +0000
Message-ID: <96871.rc481332960@nixpkgs.nixlore.dev>
In-Reply-To: <96871.patch.1c10ce66c5a1@nixpkgs.nixlore.dev>
References: <96871@nixpkgs.nixlore.dev> <96871.patch.1c10ce66c5a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96871#discussion_r481332960
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/1password-gui/default.nix b/pkgs/tools/security/1password-gui/default.nix
> @@ -2,10 +2,15 @@
>  , fetchurl
>  , appimageTools
>  , makeWrapper
> -, electron
> +, electron_9

I have a (weak) objection to this. This makes it harder to override packages. It is easier for a user to use

```
_1password-gui.override { electron = myOwnElectronFork; }
```

than

```
_1password-gui.override { electron_9 = myOwnElectronFork; }
```

Also, it isn't stable, because the arguments of the derivation change with each major electron version update. (To me the arguments are not a dependency list, but an API.)

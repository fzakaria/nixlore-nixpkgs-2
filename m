From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Mon, 25 Oct 2021 08:38:18 +0000
Message-ID: <142602.rc735378419@nixpkgs.nixlore.dev>
In-Reply-To: <142602.patch.c61af8ad4444@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev> <142602.patch.c61af8ad4444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#discussion_r735378419
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dconf/default.nix b/pkgs/development/libraries/dconf/default.nix
> @@ -52,6 +52,9 @@ stdenv.mkDerivation rec {
>      "-Dgtk_doc=${lib.boolToString (!isCross)}" # gtk-doc does do some gobject introspection, which doesn't yet cross-compile.
>    ] ++ lib.optional isCross "-Dvapi=false";
>  
> +  # for dbus-daemon
> +  checkInputs = [ dbus ];

```suggestion
  checkInputs = [
    dbus # for dbus-daemon
  ];
```

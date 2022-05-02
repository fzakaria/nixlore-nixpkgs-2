From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transgui: patch to circumvent v3 rpc issue
Date: Mon, 02 May 2022 22:20:53 +0000
Message-ID: <103909.rc863231175@nixpkgs.nixlore.dev>
In-Reply-To: <103909.patch.c0de15d581c9@nixpkgs.nixlore.dev>
References: <103909@nixpkgs.nixlore.dev> <103909.patch.c0de15d581c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103909#discussion_r863231175
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transgui/default.nix b/pkgs/applications/networking/p2p/transgui/default.nix
> @@ -33,18 +39,14 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  desktopItem = makeDesktopItem rec {
> -    name = "transgui";
> -    exec = name + " %U";
> -    icon = name;
> +  desktopItem = makeDesktopItem {
> +    name = pname;
> +    exec = pname + " %U";

```suggestion
    exec = "${pname} %U";
```

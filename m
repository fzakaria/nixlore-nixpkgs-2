From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:14:51 +0000
Message-ID: <104662.rc528660688@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528660688
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/arandr/default.nix b/pkgs/tools/X11/arandr/default.nix
> @@ -7,12 +7,12 @@ let
> [...]
> -  name = "${pname}-${version}";
> +
>  in buildPythonApplication rec {
>    inherit pname version;
>  
>    src = fetchurl {
> -    url = "https://christian.amsuess.com/tools/arandr/files/${name}.tar.gz";
> +    url = "https://christian.amsuess.com/tools/arandr/files/${pname}-${version}.tar.gz";

```suggestion
    url = "https://christian.amsuess.com/tools/${pname}/files/${pname}-${version}.tar.gz";
```

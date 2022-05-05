From: "ktor" <ktor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeular: 4.7.1 -> 4.8.0
Date: Thu, 05 May 2022 18:24:47 +0000
Message-ID: <171693.rc866195583@nixpkgs.nixlore.dev>
In-Reply-To: <171693.rc866190425@nixpkgs.nixlore.dev>
References: <171693@nixpkgs.nixlore.dev> <171693.rc866190425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171693#discussion_r866195583
X-GitHub-Login: ktor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/timeular/default.nix b/pkgs/applications/office/timeular/default.nix
> @@ -7,13 +7,13 @@
>  }:
>  
>  let
> -  version = "4.7.1";
> +  version = "4.8.0";
>    pname = "timeular";
>    name = "${pname}-${version}";

build fails without the `name`, can't figure out why:
```
└➤ nix-env -f . -i timeular
error: undefined variable 'name' at /home/ktor/development/projects/nixpkgs/pkgs/applications/office/timeular/default.nix:18:50
```
line 18:
```nix
  appimageContents = appimageTools.extractType2 {
```

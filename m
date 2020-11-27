From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] burpsuite: 2020.1 -> 2020.9.2
Date: Fri, 27 Nov 2020 12:36:28 +0000
Message-ID: <100677.rc531577730@nixpkgs.nixlore.dev>
In-Reply-To: <100677.rc531480533@nixpkgs.nixlore.dev>
References: <100677@nixpkgs.nixlore.dev> <100677.rc531480533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100677#discussion_r531577730
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/burpsuite/default.nix b/pkgs/tools/networking/burpsuite/default.nix
> @@ -1,23 +1,26 @@
> -{ stdenv, fetchurl, jre, runtimeShell }:
> +{ stdenv, fetchurl, jre, writeShellScript, chromium }:
>  
>  let
> -  version = "2020.1";
> +  version = "2020.9.2";
> +  embeddedChrome = "85.0.4183.121-1";
> +  # Chrome version can be found using:  unzip -p burpsuite.jar chromium.properties

Since you're already specifying a shell command to find the embedded chrome, couldn't we run this command as part of the package build phase to determine the correct chrome version automatically?

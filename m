From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighttpd: fix build on darwin x86_64
Date: Thu, 27 Jan 2022 21:59:13 +0000
Message-ID: <157049.rc794032494@nixpkgs.nixlore.dev>
In-Reply-To: <157049.rc794022504@nixpkgs.nixlore.dev>
References: <157049@nixpkgs.nixlore.dev> <157049.rc794022504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157049#discussion_r794032494
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/lighttpd/default.nix b/pkgs/servers/http/lighttpd/default.nix
> @@ -20,6 +21,14 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-4Uidn6dJb78uBxwzi1k7IwDTjCPx5ZZ+UsnvSC4bDiY=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "macos-10.12-avoid-ccrandomgeneratebytes.patch";
> +      url = "https://redmine.lighttpd.net/projects/lighttpd/repository/14/revisions/6791f71b20a127b5b0091020dd065f4f9c7cafb6/diff?format=diff";

`fetchpatch` is greatly preferred these days. Patches are only kept in-repo either if they've needed modification or if they're in a very early-stage package which can't use `fetchpatch` due to recursion issues.

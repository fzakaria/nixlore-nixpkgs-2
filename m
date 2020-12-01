From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: don't include testing tools by default
Date: Tue, 01 Dec 2020 09:37:32 +0000
Message-ID: <105559.rc533229664@nixpkgs.nixlore.dev>
In-Reply-To: <105559.patch.711ca9060345@nixpkgs.nixlore.dev>
References: <105559@nixpkgs.nixlore.dev> <105559.patch.711ca9060345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105559#discussion_r533229664
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iwd/default.nix b/pkgs/os-specific/linux/iwd/default.nix
> @@ -60,8 +63,9 @@ stdenv.mkDerivation rec {
>  
>    doCheck = true;
>  
> -  postInstall = ''
> +  postInstall = lib.optionalString withTestingTools ''

```suggestion
  postInstall = stdenv.lib.optionalString withTestingTools ''
```

From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: fix static build
Date: Thu, 06 Jan 2022 01:37:59 +0000
Message-ID: <153498.rc779245389@nixpkgs.nixlore.dev>
In-Reply-To: <153498.patch.dd8012c5df40@nixpkgs.nixlore.dev>
References: <153498@nixpkgs.nixlore.dev> <153498.patch.dd8012c5df40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153498#discussion_r779245389
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libselinux/default.nix b/pkgs/os-specific/linux/libselinux/default.nix
> @@ -1,10 +1,12 @@
> [...]
> -, fts
> +, fts, musl-fts
>  }:
>  
>  assert enablePython -> swig != null && python3 != null;
> -
> +let
> +  myFts = if stdenv.hostPlatform.isStatic then musl-fts else fts;

Convention would be

```
fts' = if stdenv.hostPlatform.isStatic then musl-fts else fts;
```

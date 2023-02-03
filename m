From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] colima: use lima-bin on darwin for native macOS virtualization support
Date: Fri, 03 Feb 2023 11:24:57 +0000
Message-ID: <212980.rc1095696632@nixpkgs.nixlore.dev>
In-Reply-To: <212980.patch.06a3791603d0@nixpkgs.nixlore.dev>
References: <212980@nixpkgs.nixlore.dev> <212980.patch.06a3791603d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212980#discussion_r1095696632
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
> @@ -1,14 +1,20 @@
> [...]
>  , testers
>  , colima
>  }:
>  
> +# use lima-bin on darwin to support native macOS virtualization
> +# https://github.com/NixOS/nixpkgs/pull/209171
> +let lima-drv = if stdenv.isDarwin then lima-bin else lima;
> +in

```suggestion
, colima
  # use lima-bin on darwin to support native macOS virtualization
  # https://github.com/NixOS/nixpkgs/pull/209171
, lima-drv ? if stdenv.isDarwin then lima-bin else lima
}:

```

I would like this to be configurable, in my opinion.

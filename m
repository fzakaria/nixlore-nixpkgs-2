From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boinc: add headless option
Date: Tue, 18 Jul 2023 18:33:07 +0000
Message-ID: <244146.rc1267160228@nixpkgs.nixlore.dev>
In-Reply-To: <244146.patch.3f99b556de2a@nixpkgs.nixlore.dev>
References: <244146@nixpkgs.nixlore.dev> <244146.patch.3f99b556de2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244146#discussion_r1267160228
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/boinc/default.nix b/pkgs/applications/science/misc/boinc/default.nix
> @@ -40,24 +41,25 @@ stdenv.mkDerivation rec {
> [...]
> -    patchelf
>      libX11
>      libxcb
>      xcbutil
>    ];
>  
> -  NIX_LDFLAGS = "-lX11";
> +  NIX_LDFLAGS = lib.optionals (!headless) "-lX11";

```suggestion
  NIX_LDFLAGS = lib.optionalString (!headless) "-lX11";
```
Is there any reason why you used `lib.optionals` instead of `lib.optionalString` or was this a mistake? I think `NIX_LDFLAGS` should be a string and not an array.

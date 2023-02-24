From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-enum: fix build issues on gcc 12
Date: Fri, 24 Feb 2023 21:55:03 +0000
Message-ID: <218075.rc1117711188@nixpkgs.nixlore.dev>
In-Reply-To: <218075.patch.f55af2ad596b@nixpkgs.nixlore.dev>
References: <218075@nixpkgs.nixlore.dev> <218075.patch.f55af2ad596b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218075#discussion_r1117711188
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/magic-enum/default.nix b/pkgs/development/libraries/magic-enum/default.nix
> @@ -15,7 +15,10 @@ stdenv.mkDerivation rec{
>  
>    nativeBuildInputs = [ cmake ];
>  
> -  doCheck = true;
> +  doCheck = false; # disabled test until upstream build issiues with gcc 12 see https://github.com/Neargye/magic_enum/issues/235

```suggestion
  # disable tests until upstream fixes build issues with gcc 12
  # see https://github.com/Neargye/magic_enum/issues/235
  doCheck = false;
```

Also, `issius` -> `issues` in the commit message.

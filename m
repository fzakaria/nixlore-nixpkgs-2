From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update watchman (and create all the packages it now depends on)
Date: Sun, 22 Jan 2023 21:33:41 +0000
Message-ID: <181787.rc1083548396@nixpkgs.nixlore.dev>
In-Reply-To: <181787.patch.6ee141326668@nixpkgs.nixlore.dev>
References: <181787@nixpkgs.nixlore.dev> <181787.patch.6ee141326668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181787#discussion_r1083548396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fizz/default.nix b/pkgs/development/libraries/fizz/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    sha256 = "sha256-aW4I3fKQu1ZDWKMBTEMvDmmGDcANzvnRtpUXdjPYhw0=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  cmakeDir = "../fizz";
> +
> +  cmakeFlags = [ "-Wno-dev" ] ++ lib.optionals stdenv.isDarwin [

```suggestion
  cmakeFlags = [ "-Wno-dev" ]
    ++ lib.optionals stdenv.isDarwin [
```
nit

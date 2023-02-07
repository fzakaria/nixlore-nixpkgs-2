From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailwindcss-bin: init at 3.2.4
Date: Tue, 07 Feb 2023 23:02:53 +0000
Message-ID: <214869.rc1099378033@nixpkgs.nixlore.dev>
In-Reply-To: <214869.patch.540252d00ee1@nixpkgs.nixlore.dev>
References: <214869@nixpkgs.nixlore.dev> <214869.patch.540252d00ee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214869#discussion_r1099378033
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tailwindcss/default.nix b/pkgs/development/tools/tailwindcss/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  src = srcFor archs.${system} or (throw "tailwind has not been packaged for ${system} yet.");
> +in
> +
> +stdenv.mkDerivation {
> +  inherit pname version src;
> +
> +  phases = [ "installPhase" ];

```suggestion
  dontConfigure = true;
  dontBuild = true;
```

IIRC disabling unneeded phases is preferred to overriding phases.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pop-launcher: init at 1.2.1
Date: Fri, 01 Jul 2022 19:08:10 +0000
Message-ID: <176303.rc912198805@nixpkgs.nixlore.dev>
In-Reply-To: <176303.patch.b254f540ff26@nixpkgs.nixlore.dev>
References: <176303@nixpkgs.nixlore.dev> <176303.patch.b254f540ff26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176303#discussion_r912198805
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pop-launcher/default.nix b/pkgs/applications/misc/pop-launcher/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +
> +  cargoSha256 = "sha256-cTvrq0fH057UIx/O9u8zHMsg+psMGg1q9klV5OMxtok=";
> +
> +  nativeBuildInputs = [ just ];
> +
> +  buildPhase = "just";
> +  installPhase = "just base_dir=$out/ install";

```suggestion
  buildPhase = ''
    just
  '';

  installPhase = ''
    just base_dir=$out/ install
  '';
```
Do we have thread support like makes -j?

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmfakecloud: build the web ui
Date: Sun, 04 Sep 2022 12:45:57 +0000
Message-ID: <189639.rc962308305@nixpkgs.nixlore.dev>
In-Reply-To: <189639.patch.b3b5eced13b0@nixpkgs.nixlore.dev>
References: <189639@nixpkgs.nixlore.dev> <189639.patch.b3b5eced13b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189639#discussion_r962308305
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/rmfakecloud/default.nix b/pkgs/servers/rmfakecloud/default.nix
> @@ -1,21 +1,42 @@
> [...]
>    vendorSha256 = "sha256-NwDaPpjkQogXE37RGS3zEALlp3NuXP9RW//vbwM6y0A=";
>  
> -  postPatch = ''
> -    # skip including the JS SPA, which is difficult to build
> -    sed -i '/go:/d' ui/assets.go
> +  nativeBuildInputs = [ fixup_yarn_lock yarn nodejs ];
> +
> +  # inspired by https://github.com/NixOS/nixpkgs/blob/358bf0f44fbf320ed64082fceda1ff57aab9ec83/pkgs/servers/peertube/default.nix

```suggestion
```

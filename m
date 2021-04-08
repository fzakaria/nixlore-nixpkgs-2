From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hdf5: make possible to use the v1.10 API
Date: Thu, 08 Apr 2021 00:22:59 +0000
Message-ID: <118454.rc609156463@nixpkgs.nixlore.dev>
In-Reply-To: <118454.patch.b9fcaefeb36f@nixpkgs.nixlore.dev>
References: <118454@nixpkgs.nixlore.dev> <118454.patch.b9fcaefeb36f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118454#discussion_r609156463
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdf5/1.10.nix b/pkgs/tools/misc/hdf5/1.10.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  nativeBuildInputs = [ removeReferencesTo ];
> +
> +  propagatedBuildInputs = []
> +    ++ optional (zlib != null) zlib;
> +
> +  configureFlags = []
> +    ++ optional enableShared "--enable-shared";

```suggestion
  configureFlags = optionals enableShared [ "--enable-shared" ];
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Sublime text 4
Date: Tue, 13 Apr 2021 17:48:05 +0000
Message-ID: <119351.rc612657292@nixpkgs.nixlore.dev>
In-Reply-To: <119351.patch.a762fa0b45d0@nixpkgs.nixlore.dev>
References: <119351@nixpkgs.nixlore.dev> <119351.patch.a762fa0b45d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119351#discussion_r612657292
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
> @@ -0,0 +1,159 @@
> [...]
> +    "x86_64-linux" = x64sha256;
> +  }.${stdenv.hostPlatform.system};
> +  arch = {
> +    "aarch64-linux" = "arm64";
> +    "x86_64-linux" = "x64";
> +  }.${stdenv.hostPlatform.system};
> +
> +  libPath = stdenv.lib.makeLibraryPath [ xorg.libX11 glib libglvnd openssl gtk3 cairo pango ];

```suggestion
  libPath = lib.makeLibraryPath [ xorg.libX11 glib libglvnd openssl gtk3 cairo pango ];
```

From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squeak: 4.10.2.2614 -> 5.3-19459
Date: Wed, 25 Aug 2021 15:00:51 +0000
Message-ID: <133310.rc695842056@nixpkgs.nixlore.dev>
In-Reply-To: <133310.patch.cd738002023b@nixpkgs.nixlore.dev>
References: <133310@nixpkgs.nixlore.dev> <133310.patch.cd738002023b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133310#discussion_r695842056
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/squeak/default.nix b/pkgs/development/compilers/squeak/default.nix
> @@ -1,31 +1,191 @@
> [...]
> +    hash = nullableOr args.squeakSourcesHash or null
> +      "sha256-ZViZ1VgI32LwLTEyw7utp8oaAK3UmCNJnHqsGm1IKYE=";
>    };
>  
> -  buildInputs = [ coreutils dbus freetype glib gnused libpthreadstubs
> -    pango libpulseaudio which ];
> -  nativeBuildInputs = [ cmake pkg-config ];
> +  vmBuild = "linux64x64";

Shouldn't this depend on the host architecture?

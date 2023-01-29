From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Sun, 29 Jan 2023 14:08:13 +0000
Message-ID: <186484.rc1089972350@nixpkgs.nixlore.dev>
In-Reply-To: <186484.r1274201297@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev> <186484.r1274201297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#discussion_r1089972350
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/serenity/bootstrap-source/default.nix b/pkgs/os-specific/serenity/bootstrap-source/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  dontBuild = true;
> +  dontFixup = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    patchShebangs Meta/
> +    patchShebangs Toolchain/

Why doesn't the automatic patching in fixupPhase take care of these?

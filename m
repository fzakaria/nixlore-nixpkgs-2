From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multiviewer-for-f1: init at 1.24.1
Date: Thu, 13 Jul 2023 21:12:28 +0000
Message-ID: <243291.rc1263059145@nixpkgs.nixlore.dev>
In-Reply-To: <243291.patch.5e496c9a72be@nixpkgs.nixlore.dev>
References: <243291@nixpkgs.nixlore.dev> <243291.patch.5e496c9a72be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243291#discussion_r1263059145
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/multiviewer-for-f1/default.nix b/pkgs/applications/video/multiviewer-for-f1/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +  dontBuild = true;
> +  dontConfigure = true;
> +
> +  unpackPhase = ''
> +    runHook preUnpack
> +
> +    ${dpkg}/bin/dpkg-deb -x $src . || true

dpkg should be added to nativeBuildInputs instead.

Why is the exit code ingored? that sounds dangerous

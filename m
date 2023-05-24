From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thelounge: fix build
Date: Wed, 24 May 2023 09:34:56 +0000
Message-ID: <233511.rc1203794873@nixpkgs.nixlore.dev>
In-Reply-To: <233511.patch.6347aba26aa8@nixpkgs.nixlore.dev>
References: <233511@nixpkgs.nixlore.dev> <233511.patch.6347aba26aa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233511#discussion_r1203794873
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/thelounge/default.nix b/pkgs/applications/networking/irc/thelounge/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +    runHook postConfigure
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    NODE_ENV=production yarn build

we should also move the env to some hook but out of scope

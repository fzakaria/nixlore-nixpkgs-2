From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/immich: init at 1.79.1
Date: Tue, 29 Aug 2023 15:41:47 +0000
Message-ID: <244803.rc1309027526@nixpkgs.nixlore.dev>
In-Reply-To: <244803.rc1309020766@nixpkgs.nixlore.dev>
References: <244803@nixpkgs.nixlore.dev> <244803.rc1309020766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244803#discussion_r1309027526
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/immich/default.nix b/pkgs/servers/immich/default.nix
> @@ -0,0 +1,238 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "immich-app";
> +    repo = "immich";
> +    rev = "v${version}";
> +    inherit (sources) hash;
> +  };
> +
> +  cli = buildNpmPackage' {

Yes but here we have the original source and the existing immich-cli just pulls it from npm. Either they should live on as separate packages like they do now, or the immich-cli should be removed.

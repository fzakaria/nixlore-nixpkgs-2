From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/immich: init at 1.79.1
Date: Tue, 29 Aug 2023 15:56:49 +0000
Message-ID: <244803.rc1309046964@nixpkgs.nixlore.dev>
In-Reply-To: <244803.rc1309020766@nixpkgs.nixlore.dev>
References: <244803@nixpkgs.nixlore.dev> <244803.rc1309020766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244803#discussion_r1309046964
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

Ah but that's a different (old) CLI implementation that is going to be replaced by the implementation provided in this PR. (app-immich/CLI = old cli, app-immich/immich/cli = new cli)

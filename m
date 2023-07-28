From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] kns: init @ 86502949c31432bd95895cfb26d1c5893c533d5c
Date: Fri, 28 Jul 2023 16:54:40 +0000
Message-ID: <193995.rc1277789283@nixpkgs.nixlore.dev>
In-Reply-To: <193995.patch.49eee631f4fb@nixpkgs.nixlore.dev>
References: <193995@nixpkgs.nixlore.dev> <193995.patch.49eee631f4fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193995#discussion_r1277789283
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kns/default.nix b/pkgs/applications/networking/cluster/kns/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "kns";
> +  version = "unstable-2022-04-25";
> +
> +  src = fetchFromGitHub {
> +    owner = "blendle";
> +    repo = pname;

Please don't use this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21

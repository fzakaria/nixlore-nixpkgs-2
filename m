From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigmod: init at 90
Date: Tue, 11 Jul 2023 15:16:33 +0000
Message-ID: <217229.rc1259894553@nixpkgs.nixlore.dev>
In-Reply-To: <217229@nixpkgs.nixlore.dev>
References: <217229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217229#discussion_r1259894553
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/zigmod/tests/clap/default.nix b/pkgs/development/tools/zigmod/tests/clap/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +buildZigmodPackage {
> +  pname = "zigmod-clap-test";
> +  version = "1";
> +
> +  src = ./.;
> +
> +  lockFile = fetchurl {
> +    url = "file:///" + ./zigmod.lock;

that url scheme looks rather od. Is file:/// always there? Then we should move the logic into buildZigmodPackage

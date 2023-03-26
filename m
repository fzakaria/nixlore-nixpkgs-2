From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctag: init at 1.0.3
Date: Sun, 26 Mar 2023 18:36:20 +0000
Message-ID: <216402.rc1148615113@nixpkgs.nixlore.dev>
In-Reply-To: <216402.rc1141028065@nixpkgs.nixlore.dev>
References: <216402@nixpkgs.nixlore.dev> <216402.rc1141028065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216402#discussion_r1148615113
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cctag/default.nix b/pkgs/development/libraries/cctag/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +, avx2Support ? stdenv.hostPlatform.avx2Support
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "cctag";
> +  version = "1.0.3";
> +
> +  outputs = [ "lib" "dev" "out" ];

Is that really a good idea? `cctag.out` is empty (it's only included because some hooks complain otherwise). `cctag.lib` really is the main binary output.
If `cctag.lib` were to go first, building cctag would default to an empty output which would be somewhat counterintuitive.
Not sure if there are any policies surrounding this other than "binaries should go first"

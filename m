From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] survex: init at 1.2.44
Date: Tue, 08 Jun 2021 11:56:13 +0000
Message-ID: <126145.rc647367288@nixpkgs.nixlore.dev>
In-Reply-To: <126145.patch.fb41ef3aaf69@nixpkgs.nixlore.dev>
References: <126145@nixpkgs.nixlore.dev> <126145.patch.fb41ef3aaf69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126145#discussion_r647367288
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/survex/default.nix b/pkgs/applications/misc/survex/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "survex";
> +  version = "1.2.44";
> +
> +  nativeBuildInputs = [ docbook5 x11 libGL libGLU docbook2x autoreconfHook pkg-config wxGTK30-gtk3 ffmpeg proj python (perl532.withPackages (perlPackages: with perlPackages; [ LocalePO ] )) ];
> +
> +  src = builtins.fetchGit {

Use `fetchgit` from nixpkgs instead of `builtins.fetchGit`.

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signify: allow cross-compilation
Date: Wed, 23 Feb 2022 04:54:53 +0000
Message-ID: <161176.rc812559241@nixpkgs.nixlore.dev>
In-Reply-To: <161176.rc812505117@nixpkgs.nixlore.dev>
References: <161176@nixpkgs.nixlore.dev> <161176.rc812505117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161176#discussion_r812559241
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/signify/default.nix b/pkgs/tools/security/signify/default.nix
> @@ -16,6 +16,10 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = [ libbsd ];
>  
> +  preBuild = lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) ''
> +    substituteInPlace Makefile --replace 'shell pkg-config' 'shell ${stdenv.hostPlatform.config}-pkg-config'
> +  '';
> +

Github-workflow question (I use git a lot, github hardly ever): am I, as the PR submitter, the one who is supposed to act on these suggestions?  If so how?  I can't figure out how to make github emit a patch or commit-hash for them.  The webui will let me "add to batch" them, but then when I click "commit suggestions" nothing happens.

Just trying to figure out whose court the ball is in right now.

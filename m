From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {livesplit-core,redtimer}: init
Date: Mon, 30 Aug 2021 23:03:16 +0000
Message-ID: <135479.rc698864853@nixpkgs.nixlore.dev>
In-Reply-To: <135479.rc695781768@nixpkgs.nixlore.dev>
References: <135479@nixpkgs.nixlore.dev> <135479.rc695781768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135479#discussion_r698864853
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/redtimer/default.nix b/pkgs/tools/misc/redtimer/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    ln -s ${livesplit-core}/lib/{liblivesplit_core.so,bindings/LiveSplitCore.rb} .
> +  '';
> +
> +  nativeBuildInputs = [ makeWrapper ruby gems toilet ];
> +  buildInputs = [ ncurses ];
> +
> +  installPhase = ''
> +    mkdir -p $out/{bin,share}

I do think this is a much nicer solution, as to avoid unnecessary code repetition. If you don't feel strongly about it, I'd like to keep it like as is.

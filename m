From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockstarter: init at unstable-2022-10-26
Date: Sat, 26 Nov 2022 11:15:54 +0000
Message-ID: <200139.rc1032773901@nixpkgs.nixlore.dev>
In-Reply-To: <200139.rc1016517182@nixpkgs.nixlore.dev>
References: <200139@nixpkgs.nixlore.dev> <200139.rc1016517182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200139#discussion_r1032773901
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/dockstarter/default.nix b/pkgs/tools/virtualization/dockstarter/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  doBuild = false;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    install -Dm755 main.sh $out/bin/ds
> +    wrapProgram $out/bin/ds --prefix PATH : ${lib.makeBinPath ((lib.optionals (!stdenv.isDarwin) [ sudo ]) ++ [

> happily; should I track the sudo dependency at all?

I'm not 100% sure but I do not think you should.

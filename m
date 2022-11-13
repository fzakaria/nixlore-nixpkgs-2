From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockstarter: init at unstable-2022-10-26
Date: Sun, 13 Nov 2022 21:44:00 +0000
Message-ID: <200139.rc1020968589@nixpkgs.nixlore.dev>
In-Reply-To: <200139.rc1016517182@nixpkgs.nixlore.dev>
References: <200139@nixpkgs.nixlore.dev> <200139.rc1016517182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200139#discussion_r1020968589
X-GitHub-Login: urandom2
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

happily; should I track the sudo dependency at all?

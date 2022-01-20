From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gay: init at 1.2.8
Date: Thu, 20 Jan 2022 18:42:45 +0000
Message-ID: <155541.rc789054665@nixpkgs.nixlore.dev>
In-Reply-To: <155541.r858664082@nixpkgs.nixlore.dev>
References: <155541@nixpkgs.nixlore.dev> <155541.r858664082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155541#discussion_r789054665
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gay/test-colorizes-hello-world.nix b/pkgs/tools/misc/gay/test-colorizes-hello-world.nix
> @@ -0,0 +1,10 @@
> +{ stdenv, gay }:
> +
> +stdenv.mkDerivation {
> +  name = "gay-test-colors-hello-world";
> +  meta.timeout = 10;
> +  buildCommand = ''
> +    echo Hello World | ${gay}/bin/gay | cat -v | grep -v "Hello World"

Correct me if I'm wrong, but it seems like this does nothing more than just testing if the binary doesn't crash? If that's the case, it might be more appropriate to use `installCheckPhase` in the main derivation.

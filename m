From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc: init at 2.4.1
Date: Mon, 25 Jul 2022 13:37:35 +0000
Message-ID: <173681.rc928894682@nixpkgs.nixlore.dev>
In-Reply-To: <173681.rc923184935@nixpkgs.nixlore.dev>
References: <173681@nixpkgs.nixlore.dev> <173681.rc923184935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173681#discussion_r928894682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/crc/default.nix b/pkgs/applications/networking/cluster/crc/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    make
> +    runHook postBuild
> +  '';
> +

> I can get all the tags and ldflags without too much trouble, we just need to hardcode the CRC version, the Podman version, the OpenShift version into the manifest or just drop them, which will maybe just affect the `crc version` command.

Please get version from the version variable.

> To fix the tests, I need to look at how to patch the main test because it uses `github.com/cucumber/godog` which expects the build binary to be in the `$GOPATH/go/bin` for e2e test.

we can symlink it to there



> Or should I just drop buildGoPackage and use mkDerivation ?

no, we should use our build function

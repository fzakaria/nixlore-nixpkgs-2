From: "shikanime" <shikanime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc: init at 2.4.1
Date: Mon, 18 Jul 2022 10:32:38 +0000
Message-ID: <173681.rc923204118@nixpkgs.nixlore.dev>
In-Reply-To: <173681.rc923184935@nixpkgs.nixlore.dev>
References: <173681@nixpkgs.nixlore.dev> <173681.rc923184935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173681#discussion_r923204118
X-GitHub-Login: shikanime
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

It doesn't use the default Makefile but `go build cmd/crc` directly without the go flags, then I get an error during the test because afaik it has some expectation of the build location.

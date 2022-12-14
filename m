From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudflared: 2022.8.2 -> 2022.11.1, add tests and additional platforms
Date: Wed, 14 Dec 2022 00:07:15 +0000
Message-ID: <189787.rc1047874225@nixpkgs.nixlore.dev>
In-Reply-To: <189787.rc1047833030@nixpkgs.nixlore.dev>
References: <189787@nixpkgs.nixlore.dev> <189787.rc1047833030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189787#discussion_r1047874225
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cloudflared/default.nix b/pkgs/applications/networking/cloudflared/default.nix
> @@ -17,22 +17,42 @@ buildGoModule rec {
> [...]
> +    # Workaround for: icmp_posix_test.go:28: socket: permission denied
> +    substituteInPlace "ingress/icmp_posix_test.go" \
> +      --replace "TestFunnelIdleTimeout" "SkipFunnelIdleTimeout"
>    '';
>  
>    doCheck = !stdenv.isDarwin;
>  
> +  passthru.tests = callPackage ./tests.nix { inherit version; };

First time looking into this too. It seems writing tests like this is a [documented pattern](https://ryantm.github.io/nixpkgs/contributing/coding-conventions/#ssec-inline-package-tests-writing) however you should add your own key for the test itself e.g. `passthru.tests.simple`. [home-assistant](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/home-assistant/default.nix#L361) seems to be a decent example of this.

```suggestion
  passthru.tests.simple = callPackage ./tests.nix { inherit version; };
```

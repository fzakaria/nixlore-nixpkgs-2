From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf: use testVersion utility
Date: Sun, 15 Aug 2021 00:38:49 +0000
Message-ID: <133905.rc689009445@nixpkgs.nixlore.dev>
In-Reply-To: <133905.patch.1a604de2e7d7@nixpkgs.nixlore.dev>
References: <133905@nixpkgs.nixlore.dev> <133905.patch.1a604de2e7d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133905#discussion_r689009445
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/buf/default.nix b/pkgs/development/tools/buf/default.nix
> @@ -54,13 +56,8 @@ buildGoModule rec {
> [...]
> -  installCheckPhase = ''
> -    runHook preInstallCheck
> -    $out/bin/buf --help
> -    $out/bin/buf --version 2>&1 | grep "${version}"
> -    runHook postInstallCheck
> -  '';
> +  passthru.tests.version =
> +    testVersion { package = buf; };

```suggestion
  passthru.tests.version = testVersion { package = buf; };
```

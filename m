From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okta-aws-cli: init at version 1.0.1
Date: Wed, 17 May 2023 17:24:24 +0000
Message-ID: <232097.rc1196845694@nixpkgs.nixlore.dev>
In-Reply-To: <232097.patch.5439fa8e4400@nixpkgs.nixlore.dev>
References: <232097@nixpkgs.nixlore.dev> <232097.patch.5439fa8e4400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232097#discussion_r1196845694
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/okta-aws-cli/default.nix b/pkgs/tools/admin/okta-aws-cli/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {

The package seems to build many subpacakges but only installs one

```
Building subPackage ./cmd/okta-aws-cli
Building subPackage ./cmd/root
Building subPackage ./internal/agent
Building subPackage ./internal/ansi
Building subPackage ./internal/aws
Building subPackage ./internal/backoff
Building subPackage ./internal/config
Building subPackage ./internal/output
Building subPackage ./internal/sessiontoken
```

```
ls result/bin
okta-aws-cli
```

consider specifying 

```nix
subPackages = [ "cmd/okta-aws-cli" ];
```

to limit what it's building.

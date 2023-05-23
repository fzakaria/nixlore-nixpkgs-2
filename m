From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hercules-ci-agent: sync module with upstream
Date: Tue, 23 May 2023 10:21:48 +0000
Message-ID: <233397.rc1202015620@nixpkgs.nixlore.dev>
In-Reply-To: <233397.rc1201953690@nixpkgs.nixlore.dev>
References: <233397@nixpkgs.nixlore.dev> <233397.rc1201953690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233397#discussion_r1202015620
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/hercules-ci-agent/default.nix b/pkgs/development/tools/continuous-integration/hercules-ci-agent/default.nix
> @@ -15,17 +28,47 @@ let
> [...]
>      };
>      passthru = o.passthru // {
> +
> +      tests.help = runCommand "test-hercules-ci-agent-help" { } ''
> +        (${finalAttrs.finalPackage}/bin/hercules-ci-agent --help 2>&1 || true) | grep -F -- '--config'
> +        (${lib.getExe finalAttrs.finalPackage} --help 2>&1 || true) | grep -F -- '--config'
> +        touch $out
> +      '';

Ok I fixed the update.

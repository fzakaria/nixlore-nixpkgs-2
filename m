From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec: Correct versioning flags in build
Date: Fri, 04 Aug 2023 13:53:04 +0000
Message-ID: <244077.rc1284453940@nixpkgs.nixlore.dev>
In-Reply-To: <244077.patch.4932b98c4652@nixpkgs.nixlore.dev>
References: <244077@nixpkgs.nixlore.dev> <244077.patch.4932b98c4652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244077#discussion_r1284453940
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/crowdsec/default.nix b/pkgs/tools/security/crowdsec/default.nix
> @@ -23,8 +27,12 @@ buildGoModule rec {
>    ldflags = [
>      "-s"
>      "-w"
> -    "-X github.com/crowdsecurity/crowdsec/pkg/cwversion.Version=v${version}"
> -    "-X github.com/crowdsecurity/crowdsec/pkg/cwversion.BuildDate=1970-01-01_00:00:00"
> +    "-X github.com/crowdsecurity/go-cs-lib/pkg/version.Version=v${version}"
> +    "-X github.com/crowdsecurity/go-cs-lib/pkg/version.BuildDate=1970-01-01_00:00:00"
> +    "-X github.com/crowdsecurity/go-cs-lib/pkg/version.Tag=${rev}"

With `rec` src could have remained as is and use `src.rev` here for `vX.X.X`

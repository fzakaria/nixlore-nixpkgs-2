From: "dbirks" <dbirks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copilot-cli: init at 0.6.0
Date: Wed, 11 Nov 2020 03:02:17 +0000
Message-ID: <103255.rc521062853@nixpkgs.nixlore.dev>
In-Reply-To: <103255.rc520758517@nixpkgs.nixlore.dev>
References: <103255@nixpkgs.nixlore.dev> <103255.rc520758517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103255#discussion_r521062853
X-GitHub-Login: dbirks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/copilot-cli/default.nix b/pkgs/tools/admin/copilot-cli/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  vendorSha256 = "1px4z747bnv1igxq6y4hvnfnn9y3r6hnb0q2sfk21mg8w0aj249c";
> +
> +  doCheck = true;
> +
> +  subPackages = [ "cmd/copilot" ];
> +
> +  buildFlagsArray = [
> +    "-ldflags=-s -w -X github.com/aws/copilot-cli/internal/pkg/version.Version=${src.rev} -X github.com/aws/copilot-cli/internal/pkg/cli.binaryS3BucketPath=https://ecs-cli-v2-release.s3.amazonaws.com"

Thank you, that's a good idea. It ends up being a lot cleaner too. Just switched over to it.

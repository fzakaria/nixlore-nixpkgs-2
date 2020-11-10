From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copilot-cli: init at 0.6.0
Date: Tue, 10 Nov 2020 17:54:57 +0000
Message-ID: <103255.rc520758517@nixpkgs.nixlore.dev>
In-Reply-To: <103255.patch.e585c96ee548@nixpkgs.nixlore.dev>
References: <103255@nixpkgs.nixlore.dev> <103255.patch.e585c96ee548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103255#discussion_r520758517
X-GitHub-Login: kalbasit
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

I'm worried about this binaryS3BucketPath, if it's changed upstream we may not notice that in a regular update. Can you try to make this work using make instead? See https://github.com/NixOS/nixpkgs/pull/103037 for inspiration on how to do that.

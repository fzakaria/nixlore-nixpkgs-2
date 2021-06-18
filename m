From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rekor-cli, rekor-server: 0.1.1 -> 0.2.0
Date: Fri, 18 Jun 2021 09:25:36 +0000
Message-ID: <127191.rc654282405@nixpkgs.nixlore.dev>
In-Reply-To: <127191.rc654244425@nixpkgs.nixlore.dev>
References: <127191@nixpkgs.nixlore.dev> <127191.rc654244425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127191#discussion_r654282405
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rekor/default.nix b/pkgs/tools/security/rekor/default.nix
> @@ -1,21 +1,25 @@
> [...]
> +      vendorSha256 = "1wlh505ypwyr91wi80fpbap3far3fljwjd4mql2qcqgg0b1yay9s";
>  
> -      inherit subPackages postInstall;
> +      subPackages = [ packageToBuild ];
> +
> +      preBuild = ''
> +        buildFlagsArray+=("-ldflags" "-s -w -X github.com/sigstore/rekor/${packageToBuild}/app.gitVersion=v${version}")
> +      '';

nice, I'll make sure to change my packages next time I update them :+1: 

Is there a way to find out about these kinds of changes other than word-of-mouth?

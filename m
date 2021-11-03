From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chroma: 0.9.2 -> 0.9.4
Date: Wed, 03 Nov 2021 12:44:25 +0000
Message-ID: <141981.rc741899269@nixpkgs.nixlore.dev>
In-Reply-To: <141981.patch.bd44a7dab00b@nixpkgs.nixlore.dev>
References: <141981@nixpkgs.nixlore.dev> <141981.patch.bd44a7dab00b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141981#discussion_r741899269
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/chroma/default.nix b/pkgs/tools/text/chroma/default.nix
> @@ -1,37 +1,32 @@
> [...]
> +  modRoot = "./cmd/chroma";
>  
> -  subPackages = [ "cmd/chroma" ];
> +  # substitute version info as done in goreleaser builds
> +  ldflags = [
> +    "-X" "main.version=${version}"
> +    "-X" "main.commit=${srcInfo.rev}"
> +    "-X" "main.date=${srcInfo.date}"

Missing -s -w.

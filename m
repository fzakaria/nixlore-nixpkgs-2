From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chroma: 0.9.2 -> 0.9.4
Date: Thu, 04 Nov 2021 12:08:48 +0000
Message-ID: <141981.rc742774673@nixpkgs.nixlore.dev>
In-Reply-To: <141981.rc741899269@nixpkgs.nixlore.dev>
References: <141981@nixpkgs.nixlore.dev> <141981.rc741899269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141981#discussion_r742774673
X-GitHub-Login: sternenseemann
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

Why do they need to be passed?

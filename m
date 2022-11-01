From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitLab: support for private repositories
Date: Tue, 01 Nov 2022 10:31:45 +0000
Message-ID: <176950.rc1010292973@nixpkgs.nixlore.dev>
In-Reply-To: <176950.rc892816673@nixpkgs.nixlore.dev>
References: <176950@nixpkgs.nixlore.dev> <176950.rc892816673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176950#discussion_r1010292973
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgitlab/default.nix b/pkgs/build-support/fetchgitlab/default.nix
> @@ -1,32 +1,57 @@
> [...]
> +      '' + (if useFetchGit then ''
> +        cat > netrc <<EOF
> +        machine ${domain}
> +                login ''$${varBase}USERNAME
> +                password ''$${varBase}PASSWORD
> +        EOF
> +      '' else ''
> +        touch netrc

Added a clarifying comment directly into the source.

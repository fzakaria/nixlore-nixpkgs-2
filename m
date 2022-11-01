From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitLab: support for private repositories
Date: Tue, 01 Nov 2022 10:30:58 +0000
Message-ID: <176950.rc1010292462@nixpkgs.nixlore.dev>
In-Reply-To: <176950.rc892826531@nixpkgs.nixlore.dev>
References: <176950@nixpkgs.nixlore.dev> <176950.rc892826531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176950#discussion_r1010292462
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgitlab/default.nix b/pkgs/build-support/fetchgitlab/default.nix
> @@ -1,32 +1,57 @@
> [...]
> +        cat > netrc <<EOF
> +        machine ${domain}
> +                login ''$${varBase}USERNAME
> +                password ''$${varBase}PASSWORD
> +        EOF
> +      '' else ''
> +        touch netrc
> +        curlOpts="$curlOpts --header PRIVATE-TOKEN:''$${varBase}PASSWORD"

Implemented with a temporary file and `@filename` syntax, which is anyway preferred to avoid leaking the token on the command line.

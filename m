From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitLab: support for private repositories
Date: Wed, 08 Jun 2022 20:09:54 +0000
Message-ID: <176950.rc892816673@nixpkgs.nixlore.dev>
In-Reply-To: <176950.patch.2b5981c5c79b@nixpkgs.nixlore.dev>
References: <176950@nixpkgs.nixlore.dev> <176950.patch.2b5981c5c79b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176950#discussion_r892816673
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

This is necessary because `fetchurl` always adds a `--netrc-file` argument if a `netrcPhase` is present, see https://github.com/NixOS/nixpkgs/blob/265ca0dee9c0a200f26ab32bc217055ff8096378/pkgs/build-support/fetchurl/default.nix#L158-L161

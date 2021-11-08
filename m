From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] writeShellApplication: init
Date: Mon, 08 Nov 2021 16:14:42 +0000
Message-ID: <141400.rc744879664@nixpkgs.nixlore.dev>
In-Reply-To: <141400.rc727489591@nixpkgs.nixlore.dev>
References: <141400@nixpkgs.nixlore.dev> <141400.rc727489591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141400#discussion_r744879664
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -249,6 +249,51 @@ rec {
> [...]
> +      inherit name;
> +      executable = true;
> +      destination = "/bin/${name}";
> +      text = ''
> +        #!${runtimeShell}
> +        set -o errexit
> +        set -o nounset
> +        set -o pipefail

``set -eou pipefail`` is a very standard bash line and everyone who writes bigger shell scripts should know it. Probably more people need to research what the long options do compared to the short ones.

From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] msbuild / omnisharp-roslyn updates
Date: Thu, 31 Dec 2020 13:54:13 +0000
Message-ID: <107977.rc550487864@nixpkgs.nixlore.dev>
In-Reply-To: <107977.rc550421565@nixpkgs.nixlore.dev>
References: <107977@nixpkgs.nixlore.dev> <107977.rc550421565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107977#discussion_r550487864
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/msbuild/create-deps.sh b/pkgs/development/tools/build-managers/msbuild/create-deps.sh
> @@ -0,0 +1,34 @@
> [...]
> +{ fetchurl }: [
> +EOL
> +
> +tmpdir="$(mktemp -d -p "$(pwd)")" # must be under source root
> +trap 'rm -rf $tmpdir' EXIT
> +
> +(
> +    ulimit -n 8192 # https://github.com/NuGet/Home/issues/8571

Yeah, I just checked and it doesn't change the parent shell.

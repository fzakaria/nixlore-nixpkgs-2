From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce: 21.2.0 -> 21.3.0
Date: Wed, 20 Oct 2021 11:24:31 +0000
Message-ID: <142243.rc732674663@nixpkgs.nixlore.dev>
In-Reply-To: <142243.patch.0b2f0b8d00c4@nixpkgs.nixlore.dev>
References: <142243@nixpkgs.nixlore.dev> <142243.patch.0b2f0b8d00c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142243#discussion_r732674663
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/update.sh b/pkgs/development/compilers/graalvm/community-edition/update.sh
> @@ -0,0 +1,72 @@
> [...]
> +verlte() {
> +    [  "$1" = "$(echo -e "$1\n$2" | sort -V | head -n1)" ]
> +}
> +
> +readonly old_version="$(cat version)"
> +
> +if [[ -z "${1:-}" ]]; then
> +  readonly gh_version="$(curl -s https://api.github.com/repos/graalvm/graalvm-ce-builds/releases/latest | jq --raw-output .tag_name)"

That endpoint could be rate limited. We should add a GITHUB_TOKEN if it is in the env.

From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metasploit: update to 6.0.12, add updateScript
Date: Mon, 26 Oct 2020 07:13:12 +0000
Message-ID: <101687.rc511754121@nixpkgs.nixlore.dev>
In-Reply-To: <101687.rc511708072@nixpkgs.nixlore.dev>
References: <101687@nixpkgs.nixlore.dev> <101687.rc511708072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101687#discussion_r511754121
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/metasploit/update.sh b/pkgs/tools/security/metasploit/update.sh
> @@ -0,0 +1,17 @@
> [...]
> +
> +sed -i "s#refs/tags/.*#refs/tags/$latest\"#" Gemfile
> +
> +bundler install
> +bundix
> +sed -i '/[ ]*dependencies =/d' gemset.nix
> +
> +cd "../../../../"

it is after `cd "$(dirname "$(readlink -f "$0")")"`

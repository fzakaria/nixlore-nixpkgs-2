From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haguichi: Add passthru.updateScript
Date: Tue, 07 Feb 2023 01:55:09 +0000
Message-ID: <214727.rc1098095482@nixpkgs.nixlore.dev>
In-Reply-To: <214727.patch.a2093d3ff99d@nixpkgs.nixlore.dev>
References: <214727@nixpkgs.nixlore.dev> <214727.patch.a2093d3ff99d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214727#discussion_r1098095482
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/haguichi/update.sh b/pkgs/tools/networking/haguichi/update.sh
> @@ -0,0 +1,17 @@
> [...]
> +
> +oldVersion=$(nix-instantiate --eval -E "(import \"$nixpkgs\" { config = {}; overlays = []; }).haguichi.version" | tr -d '"')
> +version=$(curl -s https://api.github.com/repos/ztefn/haguichi/releases | jq '.[] | select(.target_commitish!="elementary") | .tag_name' --raw-output | sort --version-sort --reverse | head -n1)
> +
> +if [[ $version == $oldVersion ]]; then
> +  echo "Already at latest version $version"
> +  exit 0
> +fi

`update-source-version` seems to do this check itself.

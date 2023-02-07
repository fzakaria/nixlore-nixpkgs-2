From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haguichi: Add passthru.updateScript
Date: Tue, 07 Feb 2023 16:38:42 +0000
Message-ID: <214727.rc1098914772@nixpkgs.nixlore.dev>
In-Reply-To: <214727.rc1098095482@nixpkgs.nixlore.dev>
References: <214727@nixpkgs.nixlore.dev> <214727.rc1098095482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214727#discussion_r1098914772
X-GitHub-Login: OPNA2608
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

You're right, removed the custom check.

https://github.com/NixOS/nixpkgs/blob/5a350a8f31bb7ef0c6e79aea3795a890cf7743d4/pkgs/common-updater/scripts/update-source-version#L142-L148

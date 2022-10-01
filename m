From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.spacy_models: add updateScript
Date: Sat, 01 Oct 2022 18:59:31 +0000
Message-ID: <186633.rc985133314@nixpkgs.nixlore.dev>
In-Reply-To: <186633.patch.156a3366aebd@nixpkgs.nixlore.dev>
References: <186633@nixpkgs.nixlore.dev> <186633.patch.156a3366aebd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186633#discussion_r985133314
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy/models.nix b/pkgs/development/python-modules/spacy/models.nix
> @@ -32,6 +38,28 @@ let
> [...]
> +
> +      jq -r '.[] | .pname' models.json | while IFS= read -r pname; do
> +        if [ "$(jq --arg pname "$pname" --arg spacyVersion "$spacyVersion" -r '.[] | select(.pname == $pname) | .version' models.json)" == $spacyVersion ]; then
> +          continue
> +        fi
> +
> +        newHash="$(nix-prefetch-url "https://github.com/explosion/spacy-models/releases/download/$pname-$spacyVersion/$pname-$spacyVersion.tar.gz")"
> +        jq --arg newHash "$newHash" --arg pname "$pname" --arg spacyVersion "$spacyVersion" '[(.[] | select(.pname != $pname)), (.[] | select(.pname == $pname) | .sha256 = $newHash | .version = $spacyVersion)] | sort_by(.pname)' models.json | sponge models.json

Can we split this line somewhere to be a bit shorter?

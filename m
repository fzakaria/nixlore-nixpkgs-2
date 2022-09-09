From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.spacy_models: add updateScript
Date: Fri, 09 Sep 2022 21:11:57 +0000
Message-ID: <186633.rc967486228@nixpkgs.nixlore.dev>
In-Reply-To: <186633.patch.156a3366aebd@nixpkgs.nixlore.dev>
References: <186633@nixpkgs.nixlore.dev> <186633.patch.156a3366aebd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186633#discussion_r967486228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy/models.nix b/pkgs/development/python-modules/spacy/models.nix
> @@ -32,6 +34,24 @@ let
> [...]
> +
> +      jq -r '.[] | .pname' models.json | while IFS= read -r pname; do
> +        if [ "$(jq --arg pname "$pname" -r '.[] | select(.pname == $pname) | .version' models.json)" == "${spacy.version}" ]; then
> +          continue
> +        fi
> +
> +        newHash="$(nix-prefetch-url "https://github.com/explosion/spacy-models/releases/download/$pname-${spacy.version}/$pname-${spacy.version}.tar.gz")"
> +        jq --arg newHash "$newHash" --arg pname "$pname" '[(.[] | select(.pname != $pname)), (.[] | select(.pname == $pname) | .sha256 = $newHash | .version = "${spacy.version}")] | sort_by(.pname)' models.json > tmp.json && mv tmp.json models.json

```suggestion
        jq --arg newHash "$newHash" --arg pname "$pname" '[(.[] | select(.pname != $pname)), (.[] | select(.pname == $pname) | .sha256 = $newHash | .version = "${spacy.version}")] | sort_by(.pname)' models.json | sponge models.json
```

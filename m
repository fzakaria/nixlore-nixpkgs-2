From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Firefox nix addon support
Date: Sun, 28 Jun 2020 16:48:29 +0000
Message-ID: <91724.rc446672459@nixpkgs.nixlore.dev>
In-Reply-To: <91724.patch.9712bbdf7454@nixpkgs.nixlore.dev>
References: <91724@nixpkgs.nixlore.dev> <91724.patch.9712bbdf7454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91724#discussion_r446672459
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -75,6 +83,88 @@ let
> [...]
> +            UUID="${extid}"
> +            mkdir -p "$out/$UUID"
> +            unzip -q ${src} -d "$out/$UUID"
> +            NEW_MANIFEST=$(jq '. + {"applications": { "gecko": { "id": "${extid}" }}, "browser_specific_settings":{"gecko":{"id": "${extid}"}}}' "$out/$UUID/manifest.json")
> +            echo "$NEW_MANIFEST" > "$out/$UUID/manifest.json"
> +            cd "$out/$UUID"
> +            zip -r -q -FS "$out/$UUID.xpi" *
> +            rm -r "$out/$UUID"

no need to create `$out/$UUID` if it can be done locally:

```suggestion
            mkdir -p "$UUID"
            unzip -q ${src} -d "$UUID"
            NEW_MANIFEST=$(jq '. + {"applications": { "gecko": { "id": "${extid}" }}, "browser_specific_settings":{"gecko":{"id": "${extid}"}}}' "$UUID/manifest.json")
            echo "$NEW_MANIFEST" > "$UUID/manifest.json"
            (cd "$UUID" && zip -r -q -FS "$out/$UUID.xpi" *)

```

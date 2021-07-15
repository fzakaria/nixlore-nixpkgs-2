From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discord: fix updater script
Date: Thu, 15 Jul 2021 19:58:41 +0000
Message-ID: <128633.rc670766426@nixpkgs.nixlore.dev>
In-Reply-To: <128633.patch.1f62e37efbf9@nixpkgs.nixlore.dev>
References: <128633@nixpkgs.nixlore.dev> <128633.patch.1f62e37efbf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128633#discussion_r670766426
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/base.nix b/pkgs/applications/networking/instant-messengers/discord/base.nix
> @@ -71,7 +72,15 @@ in stdenv.mkDerivation rec {
> [...]
> +  passthru.updateScript = writeScript "discord-update-script" ''
> +    #!/usr/bin/env nix-shell
> +    #!nix-shell -i bash -p curl gnugrep common-updater-scripts
> +    set -eou pipefail;
> +    url=$(curl -sI "https://discordapp.com/api/download/${builtins.replaceStrings ["discord-" "discord"] ["" "stable"] pname}?platform=linux&format=tar.gz" | grep -oP 'location: \K\S+')
> +    version=''${url##https://dl*.discordapp.net/apps/linux/}
> +    version=''${version%%/*.tar.gz}
> +    ${common-updater-scripts}/bin/update-source-version ${pname} "$version" --file=./pkgs/applications/networking/instant-messengers/discord/default.nix

```suggestion
    update-source-version ${pname} "$version" --file=./pkgs/applications/networking/instant-messengers/discord/default.nix
```

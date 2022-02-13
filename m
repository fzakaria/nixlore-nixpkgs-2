From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] epgstation: 1.7.5 -> 2.6.20
Date: Sun, 13 Feb 2022 19:56:36 +0000
Message-ID: <159865.rc805407298@nixpkgs.nixlore.dev>
In-Reply-To: <159865.patch.697ea7c69cf2@nixpkgs.nixlore.dev>
References: <159865@nixpkgs.nixlore.dev> <159865.patch.697ea7c69cf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159865#discussion_r805407298
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/epgstation/update.nix b/pkgs/applications/video/epgstation/update.nix
> @@ -49,18 +55,8 @@ in writers.writeBash "update-epgstation" ''
> [...]
> -    , recordedStreaming
> -    , recordedHLS
> -    , recordedViewer
> -    }' \
> -    "$SRC/config/config.sample.json" \
> +  ${yq}/bin/yq -j '{ urlscheme , stream }' \
> +    "$SRC/config/config.yml.template" \
>      > streaming.json

I'll rephrase: why can't a newline be added to the file automatically after this step?

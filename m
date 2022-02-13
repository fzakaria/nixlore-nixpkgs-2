From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] epgstation: 1.7.5 -> 2.6.20
Date: Sun, 13 Feb 2022 20:37:10 +0000
Message-ID: <159865.rc805411892@nixpkgs.nixlore.dev>
In-Reply-To: <159865.rc805407298@nixpkgs.nixlore.dev>
References: <159865@nixpkgs.nixlore.dev> <159865.rc805407298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159865#discussion_r805411892
X-GitHub-Login: midchildan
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

I've now removed the EditorConfig exception and did that instead. I didn't do it initially because I was concerned that there'll be other ways for EditorConfig checks to fail in future updates.

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gonic: init at 0.11.0
Date: Fri, 28 Aug 2020 23:39:42 +0000
Message-ID: <96569.rc479575329@nixpkgs.nixlore.dev>
In-Reply-To: <96569.patch.9ff28ce74325@nixpkgs.nixlore.dev>
References: <96569@nixpkgs.nixlore.dev> <96569.patch.9ff28ce74325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96569#discussion_r479575329
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gonic/default.nix b/pkgs/servers/gonic/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +       server/encode/encode.go \
> +      --replace \
> +        'ffmpegPath = "/usr/bin/ffmpeg"' \
> +        'ffmpegPath = "${ffmpeg}/bin/ffmpeg"' \
> +  '';
> +
> +  passthru.updateScript = writers.writeDash "update-gonic" ''
> +    ${vgo2nix}/bin/vgo2nix \

Ideally, `updateScript` should also find the latest version and update the hash in the source file.

`genericUpdater` might help https://github.com/NixOS/nixpkgs/pull/85304#issuecomment-614121523

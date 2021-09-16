From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pipe-viewer: init at 0.1.4
Date: Thu, 16 Sep 2021 20:59:03 +0000
Message-ID: <136119.rc710478063@nixpkgs.nixlore.dev>
In-Reply-To: <136119.patch.6b960506f789@nixpkgs.nixlore.dev>
References: <136119@nixpkgs.nixlore.dev> <136119.patch.6b960506f789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136119#discussion_r710478063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/pipe-viewer/default.nix b/pkgs/applications/video/pipe-viewer/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram "$out/bin/pipe-viewer" \
> +      --prefix PATH : "${lib.makeBinPath [ ffmpeg wget youtube-dl ]}"
> +  '' + lib.optionalString withGtk3 ''
> +    wrapProgram "$out/bin/gtk-pipe-viewer" \
> +      --prefix PATH : "${lib.makeBinPath [ ffmpeg wget xdg-utils youtube-dl ]}"

Does this double wrap?

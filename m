From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] substudy: init at 0.6.10
Date: Wed, 20 Sep 2023 17:30:09 +0000
Message-ID: <256309.rc1331970085@nixpkgs.nixlore.dev>
In-Reply-To: <256309.patch.d681d9126f2f@nixpkgs.nixlore.dev>
References: <256309@nixpkgs.nixlore.dev> <256309.patch.d681d9126f2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256309#discussion_r1331970085
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/substudy/package.nix b/pkgs/by-name/su/substudy/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  postFixup = ''
> +    wrapProgram "$out/bin/substudy" \
> +      --prefix PATH : ${lib.makeBinPath [ ffmpeg ]}
> +  '';
> +
> +  meta = with lib; {

Is there something that could be added as `meta.mainProgram`?

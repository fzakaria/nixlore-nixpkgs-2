From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pragha: init at 1.3.4
Date: Thu, 18 Feb 2021 02:17:55 +0000
Message-ID: <113356.rc578079348@nixpkgs.nixlore.dev>
In-Reply-To: <113356.patch.ec37ccb39242@nixpkgs.nixlore.dev>
References: <113356@nixpkgs.nixlore.dev> <113356.patch.ec37ccb39242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113356#discussion_r578079348
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pragha/default.nix b/pkgs/applications/audio/pragha/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    sqlite
> +    taglib
> +    zlib
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/pragha \
> +      --prefix PATH ":" ${lib.makeBinPath [ "$out" which  glyr ]} \

Would it be a good idea to move the packages from $out to $out/bin which is in PATH by default?

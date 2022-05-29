From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pridefetch: init at 1.0.0
Date: Sun, 29 May 2022 21:59:16 +0000
Message-ID: <174095.rc884329333@nixpkgs.nixlore.dev>
In-Reply-To: <174095.rc884329285@nixpkgs.nixlore.dev>
References: <174095@nixpkgs.nixlore.dev> <174095.rc884329285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174095#discussion_r884329333
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pridefetch/default.nix b/pkgs/tools/misc/pridefetch/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    ]))
> +  ];
> +  buildPhase = ''
> +    runHook preBuild
> +    pushd src
> +    zip -r ../pridefetch.zip ./*
> +    popd
> +    echo '#!/usr/bin/env python' | cat - pridefetch.zip > pridefetch

Also, the dance with zipping still looks a bit weird to me. Why is it needed again?

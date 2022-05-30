From: "Minion3665" <Minion3665@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pridefetch: init at 1.0.0
Date: Mon, 30 May 2022 00:59:33 +0000
Message-ID: <174095.rc884352527@nixpkgs.nixlore.dev>
In-Reply-To: <174095.rc884329285@nixpkgs.nixlore.dev>
References: <174095@nixpkgs.nixlore.dev> <174095.rc884329285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174095#discussion_r884352527
X-GitHub-Login: Minion3665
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

> Also, the dance with zipping still looks a bit weird to me. Why is it needed again?

we have multiple python files in our project, and we can't just add a shebang to the top of our entry point file and be done with it as otherwise either the structure would change or we'd have to move all of the files into the bin directory. Zipping allows us to have a single file that contains all of the code and can be executed by python

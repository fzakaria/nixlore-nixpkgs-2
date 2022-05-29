From: "Minion3665" <Minion3665@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pridefetch: init at 1.0.0
Date: Sun, 29 May 2022 00:55:58 +0000
Message-ID: <174095.rc884194815@nixpkgs.nixlore.dev>
In-Reply-To: <174095.rc884190724@nixpkgs.nixlore.dev>
References: <174095@nixpkgs.nixlore.dev> <174095.rc884190724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174095#discussion_r884194815
X-GitHub-Login: Minion3665
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pridefetch/default.nix b/pkgs/tools/misc/pridefetch/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    ]))
> +    zip
> +  ];
> +  unpackPhase = "true";
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cd ${src}/src
> +    zip -r $out/pridefetch.zip *

You're right; I've changed it from all being in installPhase to being partly in installPhase and partly in buildPhase. installPhase now only moves the completed executable to the bin directory, whereas buildPhase zips the files and adds the header so the program can be executed by python

From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qownnotes: add darwin support
Date: Sun, 08 Jan 2023 12:37:26 +0000
Message-ID: <208752.rc1064135803@nixpkgs.nixlore.dev>
In-Reply-To: <208752.rc1064134169@nixpkgs.nixlore.dev>
References: <208752@nixpkgs.nixlore.dev> <208752.rc1064134169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208752#discussion_r1064135803
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/qownnotes/default.nix b/pkgs/applications/office/qownnotes/default.nix
> @@ -1,29 +1,69 @@
> [...]
> +    qtwayland
> +    qtwebsockets
> +    qtx11extras
> +    qtxmlpatterns
> +  ];
> +
> +  postInstall = ''
> +    ln -s $out/bin/${appname} $out/bin/${pname}

Then please symlink the darwin binary (to `$out/bin/${appname}`) before `ln -s $out/bin/${appname} $out/bin/${pname}`, so that we have two files in `$out/bin` under both Linux and macOS.

From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mac-telnet: init at 0.4.4
Date: Sat, 02 Nov 2024 15:23:42 +0000
Message-ID: <241923.rc1826587740@nixpkgs.nixlore.dev>
In-Reply-To: <241923.rc1320574730@nixpkgs.nixlore.dev>
References: <241923@nixpkgs.nixlore.dev> <241923.rc1320574730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241923#discussion_r1826587740
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mac-telnet/default.nix b/pkgs/tools/networking/mac-telnet/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    gettext
> +  ];
> +
> +  patchPhase = ''
> +    runHook prePatch
> +
> +    # Remove unnecessary chmodding from Makefile
> +    head -1 config/Makefile.am > config/Makefile.am

What @doronbehar said but with `--replace-fail`

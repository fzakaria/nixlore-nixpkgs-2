From: "suominen" <suominen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colorless: init at 109
Date: Mon, 16 Jan 2023 08:57:54 +0000
Message-ID: <210866.rc1070979214@nixpkgs.nixlore.dev>
In-Reply-To: <210866.rc1070940750@nixpkgs.nixlore.dev>
References: <210866@nixpkgs.nixlore.dev> <210866.rc1070940750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210866#discussion_r1070979214
X-GitHub-Login: suominen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/colorless/default.nix b/pkgs/tools/misc/colorless/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    "TOOLPATH=${coreutils}/bin:${gnused}/bin:${less}/bin"
> +    "PREFIX=${placeholder "out"}"
> +    "SHELL=${dash}/bin/dash"
> +  ];
> +
> +  preInstall = ''
> +    mkdir -p $out/bin $out/share/man/man1
> +  '';

With modern packaging systems that's probably the best practice. I can make that change in the next version of `colorless` and across other tools I maintain.

On legacy systems `/usr/local/bin` and `/usr/local/man/man1` had many different practices in the past: most notably the question of having writability by the `staff` group or not. I felt that it was better to error out during `make install` than create them with the "wrong" permissions.

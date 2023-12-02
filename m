From: "peeley" <peeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] am2rlauncher: init at 2.3.0
Date: Sat, 02 Dec 2023 22:07:08 +0000
Message-ID: <253203.rc1412885408@nixpkgs.nixlore.dev>
In-Reply-To: <253203.rc1412868973@nixpkgs.nixlore.dev>
References: <253203@nixpkgs.nixlore.dev> <253203.rc1412868973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253203#discussion_r1412885408
X-GitHub-Login: peeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/am2rlauncher/default.nix b/pkgs/games/am2rlauncher/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +  dotnetFlags =
> +    [ ''-p:DefineConstants="NOAPPIMAGE;NOAUTOUPDATE;PATCHOPENSSL"'' ];
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/AM2RLauncher.Gtk \
> +      --prefix PATH : ${
> +        lib.makeBinPath [ am2r-run xdelta file busybox openjdk patchelf ]
> +      } \

Whoops sorry, that was left over from debugging the package. Removed.

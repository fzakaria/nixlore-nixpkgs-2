From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt: include qttranslations properly
Date: Fri, 04 Aug 2023 05:51:09 +0000
Message-ID: <246022.rc1284008153@nixpkgs.nixlore.dev>
In-Reply-To: <246022.rc1284002733@nixpkgs.nixlore.dev>
References: <246022@nixpkgs.nixlore.dev> <246022.rc1284002733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246022#discussion_r1284008153
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qttranslations.nix b/pkgs/development/libraries/qt-6/modules/qttranslations.nix
> @@ -5,4 +5,10 @@
> [...]
>    pname = "qttranslations";
>    qtInputs = [ qttools ];
> +  outputs = [ "out" ];
> +
> +  # FIXME: this should probably be lifted into qtModule
> +  postFixup = ''
> +    rm -rf $out/nix-support
> +  '';

> We should drop the `qtInputs` shorthand one day. Can we use `buildInputs` here?

https://github.com/NixOS/nixpkgs/blob/c5b5fad9134ed3b523a0e28d5ee554af8de9d3af/pkgs/development/libraries/qt-6/qtModule.nix#L25

It's just another name for `propagatedBuildInputs` anyway.

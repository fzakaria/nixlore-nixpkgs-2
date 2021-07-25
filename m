From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.9.27 -> 0.10.1
Date: Sun, 25 Jul 2021 04:33:13 +0000
Message-ID: <131415.rc676081594@nixpkgs.nixlore.dev>
In-Reply-To: <131415.patch.c39cde2537dd@nixpkgs.nixlore.dev>
References: <131415@nixpkgs.nixlore.dev> <131415.patch.c39cde2537dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131415#discussion_r676081594
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/xonsh/default.nix b/pkgs/shells/xonsh/default.nix
> @@ -49,7 +65,7 @@ python3Packages.buildPythonApplication rec {
>      changelog = "https://github.com/xonsh/xonsh/raw/${version}/CHANGELOG.rst";
>      license = licenses.bsd3;
>      maintainers = with maintainers; [ spwhitt vrthra ];
> -    platforms = platforms.all;
> +    platforms = python3Packages.python.meta.platforms;

platforms can be removed completely since that is already the default
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/mk-python-derivation.nix#L177

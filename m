From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dupeguru: 4.0.4 -> 4.1.1
Date: Wed, 29 Dec 2021 00:35:39 +0000
Message-ID: <120322.rc776113021@nixpkgs.nixlore.dev>
In-Reply-To: <120322.rc776109851@nixpkgs.nixlore.dev>
References: <120322@nixpkgs.nixlore.dev> <120322.rc776109851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120322#discussion_r776113021
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dupeguru/default.nix b/pkgs/applications/misc/dupeguru/default.nix
> @@ -58,14 +56,26 @@ python3Packages.buildPythonApplication rec {
> [...]
> +  checkInputs = [
> +    pytestCheckHook
> +    distro
> +    send2trash
> +  ];
> +
> +  preCheck = ''
> +    export HOME=$(pwd)

Looks like the Python tests try to write to the `$HOME` folder. The manual seems to [suggest `export HOME=$(mktemp -d)`](https://github.com/NixOS/nixpkgs/blob/a0bf6b28dff054b4d95f28ff7e2d7b99b60aa027/doc/languages-frameworks/python.section.md?plain=1#L1258), but it seems this also works.

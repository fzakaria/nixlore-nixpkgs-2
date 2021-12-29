From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dupeguru: 4.0.4 -> 4.1.1
Date: Wed, 29 Dec 2021 12:17:28 +0000
Message-ID: <120322.rc776297978@nixpkgs.nixlore.dev>
In-Reply-To: <120322.rc776109851@nixpkgs.nixlore.dev>
References: <120322@nixpkgs.nixlore.dev> <120322.rc776109851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120322#discussion_r776297978
X-GitHub-Login: SCOTT-HAMILTON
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

Fixed.

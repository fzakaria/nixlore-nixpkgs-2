From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.click-aliases: 1.0.1 -> 1.0.2
Date: Sun, 01 Oct 2023 12:33:31 +0000
Message-ID: <257787.rc1342129372@nixpkgs.nixlore.dev>
In-Reply-To: <257787.rc1342103201@nixpkgs.nixlore.dev>
References: <257787@nixpkgs.nixlore.dev> <257787.rc1342103201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257787#discussion_r1342129372
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/click-aliases/default.nix b/pkgs/development/python-modules/click-aliases/default.nix
> @@ -30,6 +27,8 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "click_aliases" ];
>  
> +  passthru.updateScript = nix-update-script { };
> +

I just tried `nix-shell ./maintainers/scripts/update.nix --argstr package python3Packages.click-aliases` on `master` and it did not work.

Edit: should I remove the updateScript anyway?

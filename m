From: "lychronicity" <lychronicity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: Nushell configuration
Date: Wed, 05 Jul 2023 22:24:01 +0000
Message-ID: <193880.c1622611744@nixpkgs.nixlore.dev>
In-Reply-To: <193880@nixpkgs.nixlore.dev>
References: <193880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193880#issuecomment-1622611744
X-GitHub-Login: lychronicity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct.  But, at least as far as I can tell, the `programs.nushell` home-manager module does not provide the functionality of loading all the required environment variables so that nushell can be used as the _default_ nixOS shell.

You can indeed set nushell as your default user shell via `users.users.<myusername>.shell = pkgs.nushell` , but you will not be able to call any of your installed packages as the `PATH` is not setup in the generated nushell configs (`env.nu` or `config.nu`) to allow for the calling of nix tools/installed packages.

From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `programs.ccache.enable` + `.packageNames` has no effect
Date: Mon, 02 May 2022 18:12:19 +0000
Message-ID: <140410.c1115205616@nixpkgs.nixlore.dev>
In-Reply-To: <140410@nixpkgs.nixlore.dev>
References: <140410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140410#issuecomment-1115205616
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the default ccache cachedir, `/var/cache/ccache`, to you the `nix.settings.extra-sandbox-paths` option. You can also set it at the flake level via the `nixConfig.extra-sandbox-paths` option in flake.nix. I'm not sure why enabling the program doesn't add the path to the sandbox paths.

Also, from related issues it looks like some mkDerivation wrapper are not correctly overridden to enable ccache. Once you confirm that ccache is working, I think it would be best to create separate issues for each package/mkDerivation wrapper that isn't respecting the setting.

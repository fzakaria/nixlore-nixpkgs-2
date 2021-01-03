From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-setup: free() Invalid Pointer
Date: Sun, 03 Jan 2021 13:29:16 +0000
Message-ID: <108262.c753617349@nixpkgs.nixlore.dev>
In-Reply-To: <108262@nixpkgs.nixlore.dev>
References: <108262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108262#issuecomment-753617349
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Yeah, that's as much as I gathered as well. Looking at the `glibc` code, it seems to get quite far along in the loading process before crashing. It also seems to crash at a different place when `php -v` is run, so php might be a red herring.

@aanderse That is the version of `php` you get in `nix-shell` with the commit the remote machine is on. It's different from the one used by `nextcloud` and even links to a different `glibc`, but crashes the same way nonetheless.

@Thunderbottom Could you try running `nix-store --verify-path $(nix-store -qR /nix/store/vc7rr3jz8mnvhl1ii6zj1bkwvhcs2jwm-php-with-extensions-7.4.12)`? It should check the integrity of the `php` package used by `nextcloud` and all its dependencies.

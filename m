From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yubioath-desktop 5.0.4: error finding yubikey
Date: Thu, 26 Nov 2020 10:15:40 +0000
Message-ID: <104940.c734207810@nixpkgs.nixlore.dev>
In-Reply-To: <104940@nixpkgs.nixlore.dev>
References: <104940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104940#issuecomment-734207810
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@djmaze now you can bisect your environment variables to figure out the breaking one. I suspect it has something to do with qt plugins that are loading from $HOME/.nix-profile and preventing python to load its own ssl library. You can export `LD_DEBUG=libs` to see if a different openssl is loaded before yours.

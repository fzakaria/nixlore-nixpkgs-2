From: "simoneruffini" <simoneruffini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When booting old generation, nix-env --list-generations has wrong "current"
Date: Wed, 14 Sep 2022 18:38:27 +0000
Message-ID: <163936.c1247160092@nixpkgs.nixlore.dev>
In-Reply-To: <163936@nixpkgs.nixlore.dev>
References: <163936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163936#issuecomment-1247160092
X-GitHub-Login: simoneruffini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had a chat with a nix-telegram group member, he said that since booting from another version is temporary, it is correct that `/nix/var/nix/profiles/system` points to the last generation, in fact to change that one you should use `nixos-rebuild boot --rollback`. Instead if you want to know how your current system is configured you need to look at `/run/current-system`, that most probably is the generation loaded by bash to be put in your path.

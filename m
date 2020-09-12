From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/initrd-network-ssh: fix with real initrd secrets implementation
Date: Sat, 12 Sep 2020 18:44:45 +0000
Message-ID: <91744.c691529537@nixpkgs.nixlore.dev>
In-Reply-To: <91744@nixpkgs.nixlore.dev>
References: <91744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91744#issuecomment-691529537
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I worry a little about breaking working configs 

@emilazy now that I think of it, I fully agree that this is quite important to keep in mind! For instance, I'm now using `hostKeys = [ /run/keys/sshkey ]` rather than `["/run/keys/sshkey"]` to make sure that the file from the key directory of nixops gets copied to `/etc/ssh/sshkey` and AFAICS this patch would leak my hostkey into the nix-store when deploying it with my current config.

From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 21.05 `nixos-install` process does not work with `environment.systemPackages`
Date: Sat, 05 Jun 2021 22:23:36 +0000
Message-ID: <125860.c855303792@nixpkgs.nixlore.dev>
In-Reply-To: <125860@nixpkgs.nixlore.dev>
References: <125860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125860#issuecomment-855303792
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I've narrowed it down to the following line of `/mnt/etc/nixos/configuration.nix`:
```
environment.systemPackages = with pkgs; [ home-manager ];
```
Without this one line everything builds fine, with it `nixos-install` fails. But this seems like an entirely innocuous setting. Why would this brick the build?

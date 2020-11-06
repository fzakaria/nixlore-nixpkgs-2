From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move some qt5 style packages to qt5-packages.nix
Date: Fri, 06 Nov 2020 21:15:51 +0000
Message-ID: <102594.c723303178@nixpkgs.nixlore.dev>
In-Reply-To: <102594@nixpkgs.nixlore.dev>
References: <102594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102594#issuecomment-723303178
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It’s still rebuilding... Takes a lot of time.

@unclechu I don't know if you finished building **your system** with this PR, but you could also try this, and it should cost you less rebuilds:

```
# If you need to: git clone https://github.com/NixOS/nixpkgs
cd nixpkgs
git checkout nixos-unstable
git pull
curl -Ls https://github.com/NixOS/nixpkgs/pull/102594.patch | git apply
sudo nixos-rebuild switch -I nixpkgs=$PWD
```

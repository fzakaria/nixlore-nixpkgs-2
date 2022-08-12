From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Attempt to source .profile if .xprofile not found
Date: Fri, 12 Aug 2022 13:56:54 +0000
Message-ID: <185987.c1213139405@nixpkgs.nixlore.dev>
In-Reply-To: <185987@nixpkgs.nixlore.dev>
References: <185987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185987#issuecomment-1213139405
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it in a VM with

```sh
cd /tmp/
git clone --depth 1 --branch display-manager-read-.profile https://github.com/LoveIsGrief/nixpkgs.git
sudo nixos-rebuild switch -I nixpkgs=/tmp/nixpkgs
```

`$HOME/.profile`
```
export THIS_ENV_VAR=test
echo $XDG_CURRENT_DESKTOP > /tmp/desktop
echo $THIS_ENV_VAR >> /tmp/desktop
```

And after logging in got 

`/tmp/desktop`
```
KDE
test
```

(my desktop is KDE, for someone using another DM, it will probably be different).

Marking as ready without release notes, since this is a minor change, imo.

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move some qt5 style packages to qt5-packages.nix
Date: Fri, 06 Nov 2020 09:45:47 +0000
Message-ID: <102594.c722984169@nixpkgs.nixlore.dev>
In-Reply-To: <102594@nixpkgs.nixlore.dev>
References: <102594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102594#issuecomment-722984169
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems this doesn’t fix #98009 (am I testing it correctly?):

I'm afraid not. The nixos module that I changed here is installing some qt libraries to your system, and this change ensures other qt libraries are installed as well. So, you'd need to rebuild your system with this patch - i.e perhaps:

```
sudo nixos-rebuild switch -I nixpkgs=https://github.com/doronbehar/nixpkgs/archive/5104e6a8526d1092d37c1d7a97e44697dd61459d.tar.gz
```

**Note the change in the hash**.

From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: make services with DynamicUser depend on nscd
Date: Tue, 01 Dec 2020 16:15:10 +0000
Message-ID: <105354.c736655216@nixpkgs.nixlore.dev>
In-Reply-To: <105354@nixpkgs.nixlore.dev>
References: <105354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105354#issuecomment-736655216
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way I expected `systemctl restart` to behave seems to be exactly described in : https://github.com/systemd/systemd/issues/2607  

For now; perhaps we should make sure in our activation script that `nscd` is always restarted before any other services; instead of adding this direct dependency everywhere?  It's also not a very attractive solution. I wish systemd would just be able to do the right thing for us here.

I don't know which of the two options is best.   I'm ok with adding the direct dependency to all services but I'd prefer if our activation script would understand the entire dependency graph  but that's probably too much to ask for now.   inplace system activation is just a bit buggy and racey in its current shape =(

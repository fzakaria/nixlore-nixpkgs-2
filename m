From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: Split recursive mkdir with permissions
Date: Mon, 15 Jan 2024 09:50:21 +0000
Message-ID: <236744.c1891753896@nixpkgs.nixlore.dev>
In-Reply-To: <236744@nixpkgs.nixlore.dev>
References: <236744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236744#issuecomment-1891753896
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```shell
> > ❯ mkdir foo
> > ❯ mkdir foo
> > mkdir: cannot create directory ‘foo’: File exists
> > ❯ mkdir -p foo
> > ❯
> > ```
> 
> Nix builds are reproducible, so there shouldn't be any need for that.

But unless you're running an impermanence setup, `/bin` will most probably already exist on your root filesystem, and so the activation script will fail without `-p`, won't it?

From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: Split recursive mkdir with permissions
Date: Mon, 15 Jan 2024 08:04:57 +0000
Message-ID: <236744.c1891521435@nixpkgs.nixlore.dev>
In-Reply-To: <236744@nixpkgs.nixlore.dev>
References: <236744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236744#issuecomment-1891521435
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think it may be better to keep `-p` but do the permissions with a separate chmod call.
> 
> Any reasons why? Using `-p` when creating a directory on the root is pointless, because the root directory *must* already exist. And setting the permissions using a separate command is slower.

```bash
❯ mkdir foo
❯ mkdir foo
mkdir: cannot create directory ‘foo’: File exists
❯ mkdir -p foo
❯
```

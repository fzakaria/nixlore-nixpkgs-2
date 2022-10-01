From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: add automatic nilfs2 detection
Date: Sat, 01 Oct 2022 11:31:24 +0000
Message-ID: <193773.c1264336163@nixpkgs.nixlore.dev>
In-Reply-To: <193773@nixpkgs.nixlore.dev>
References: <193773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193773#issuecomment-1264336163
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed another issue, nilfs2 filesystem need to run the program `nilfs_cleanerd` to handle the garbage collection, but it was failing on NixOS.

It turned out it requires a `/etc/nilfs_cleanerd.conf` configuration file. Just create an empty one when there is a nilfs filesystem, and I added a simple nixos module to make it configurable.

It works fine on my laptop using nilfs2 as its root filesystem :+1:

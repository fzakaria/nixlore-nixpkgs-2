From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add `application/javascript` to `compressMimeTypes`
Date: Tue, 03 Oct 2023 18:52:16 +0000
Message-ID: <254386.c1745539439@nixpkgs.nixlore.dev>
In-Reply-To: <254386@nixpkgs.nixlore.dev>
References: <254386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254386#issuecomment-1745539439
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marking this for backport, because I think that not compressing JavaScript files when using nginx is a bug. I use NixOS 23.05 on my own server, and as a result https://pastebin.run has uncompressed JavaScript (asset requests aren't proxied through an application: https://github.com/xfix/xfix.pw/blob/master/configuration/services/pastebinrun/default.nix).

Also, `application/javascript` files used to be compressed in 22.11, this was a regression introduced in https://github.com/NixOS/nixpkgs/pull/187994 from what I can tell.

From: "kangaroo" <kangaroo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sssd_be crashes in 22.11
Date: Sat, 31 Dec 2022 05:43:31 +0000
Message-ID: <205859.c1368169069@nixpkgs.nixlore.dev>
In-Reply-To: <205859@nixpkgs.nixlore.dev>
References: <205859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205859#issuecomment-1368169069
X-GitHub-Login: kangaroo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes it: https://gist.github.com/kangaroo/0bc1611503d03e407e2c70647e1359dc

I haven't spent the time to figure out if nixos resolved this a different way before, but the issue is that talloc randomizes its magic on launch with a library constructor.  The fact that sssd is linked against system talloc, but samba uses its own means they are initialized with different values.

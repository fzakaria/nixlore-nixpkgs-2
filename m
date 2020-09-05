From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] initrd: cross compile fix
Date: Sat, 05 Sep 2020 19:36:03 +0000
Message-ID: <96005.c687653402@nixpkgs.nixlore.dev>
In-Reply-To: <96005@nixpkgs.nixlore.dev>
References: <96005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96005#issuecomment-687653402
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah one additional thing occurred to me when looking at the code again:
The default arguments (in case none are specified) for the friendly interface in the `xz` case should probably include `--check=crc32`, because the kernel requires it (the defaults won't work and lead to a non booting system). Maybe we should even unconditionally append that to the command line for `xz`..

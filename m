From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-fileinfo-8.1.14 fails to build
Date: Sat, 25 Mar 2023 11:56:07 +0000
Message-ID: <200864.c1483804895@nixpkgs.nixlore.dev>
In-Reply-To: <200864@nixpkgs.nixlore.dev>
References: <200864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200864#issuecomment-1483804895
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My `/tmp` is on the ZFS root, so `/` (and i dont have set tmp as tmpfs).
I did take a look at the test that is failing, and what i found suspcious is that it tries to open some special charaters ( `\xfc\x63` to be more specific).  My ZFS pool is set to utfonly and formD normalization (which are the recommended defaults when checking the zfs manual). 
That could possibly be the reason for the fail, when being build on a ZFS pool. 
I already had my `/nix/store` converted to a `utfonly=off` and `normalization=none` which unbroke  https://github.com/NixOS/nixpkgs/issues/205780 i suspect here a similar issue. Ill test that out and report back.

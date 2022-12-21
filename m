From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Speed up application startup by using `ld.so.cache`
Date: Wed, 21 Dec 2022 12:05:45 +0000
Message-ID: <207061.c1361232414@nixpkgs.nixlore.dev>
In-Reply-To: <207061@nixpkgs.nixlore.dev>
References: <207061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207061#issuecomment-1361232414
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> buildEnv (and presumably symlinkJoin and friends) don't seem to like the approach :(

Adding `etc/ldconfig.so.cache` to this block will fix `buildEnv`:
https://github.com/NixOS/nixpkgs/blob/339ff0387aa51495586b69c9052e573465126bcb/pkgs/build-support/buildenv/builder.pl#L125-133

Not sure what to do about `symlinkJoin`, though; maybe it doesn't suffer from this issue (or at least won't fail to build)? Will test ASAP.

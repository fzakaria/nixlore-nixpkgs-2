From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: releaseTools.debBuild doesn't seem to work anymore and should/maybe be removed.
Date: Sun, 10 Oct 2021 17:09:20 +0000
Message-ID: <134572.c939517834@nixpkgs.nixlore.dev>
In-Reply-To: <134572@nixpkgs.nixlore.dev>
References: <134572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134572#issuecomment-939517834
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe something could have been broken along with that?

Actually, my commit in #110628 was correct.

What happened here is that someone added lib one more time to `pkgs/build-support/release/debian-build.nix` and then these two commits were merged into master which removed both occurences:
* 9744abab00769098b7d159a6426647ed78eb6494
* 56dc6a7f0870ed543f4cc19a6193072588f47818

We should revert one of these commits to fix this issue.

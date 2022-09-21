From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Semgrep crashes on `semgrep scan`
Date: Wed, 21 Sep 2022 12:11:37 +0000
Message-ID: <192149.c1253618314@nixpkgs.nixlore.dev>
In-Reply-To: <192149@nixpkgs.nixlore.dev>
References: <192149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192149#issuecomment-1253618314
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for raising this.
It's installed with 755 perms so it should end up executable in the nix store...

https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/semgrep/semgrep-core.nix#L14

I'm guessing it's actually a linking issue if you double check the permissions of the file. Their pre-built semgrep-core is meant to be static so its a bit odd that it's started having issues

`ldd` or `file` might show something

Im away from my dev machine right now so i cant do any debugging

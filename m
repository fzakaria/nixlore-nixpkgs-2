From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] remove some packages marked broken for over 1.5 years
Date: Sat, 25 Jun 2022 14:04:45 +0000
Message-ID: <175961.c1166294438@nixpkgs.nixlore.dev>
In-Reply-To: <175961@nixpkgs.nixlore.dev>
References: <175961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175961#issuecomment-1166294438
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> oops. Thanks for noticing that. I skimmed to other commits again and I _think_ I got all the files in those.

Assuming that a package removal means removing its `default.nix`, it looks like syncthing-gtk's patch was the only left-over according to this snippet run against latest master:

```
$ git ls-files $(gh pr diff 175961 | lsdiff --strip=1 -i '*/default.nix' | rev | cut -d/ -f2- | rev)
pkgs/applications/networking/syncthing-gtk/paths.patch
```

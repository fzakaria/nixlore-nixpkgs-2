From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.09: allow hardware.u2f to be superfluously set, to ease staged migrations
Date: Tue, 22 Sep 2020 10:53:02 +0000
Message-ID: <98456.c696647004@nixpkgs.nixlore.dev>
In-Reply-To: <98456@nixpkgs.nixlore.dev>
References: <98456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98456#issuecomment-696647004
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is desirable - it creates much more git noise when changing `mkSuperfluousOptionModule` to `mkRemovedOptionModule`.

If you can't migrate all your machines at once, can't you just check for the nixpkgs version in your configuration code, and set it optionally, depending on `(pkgs.lib.versionOlder pkgs.lib.version "20.09")`?

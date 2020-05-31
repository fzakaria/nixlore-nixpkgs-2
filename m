From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: vendoring doesn't copy C sources
Date: Sun, 31 May 2020 21:53:18 +0000
Message-ID: <89128.c636535710@nixpkgs.nixlore.dev>
In-Reply-To: <89128@nixpkgs.nixlore.dev>
References: <89128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89128#issuecomment-636535710
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly this is never going to work. The upstream go issue is
https://github.com/golang/go/issues/26366
but in short, go is stripping the c code semi intentionally and you really shouldn't be distributing c via go :)
If you look in the tree there are multiple cases where c code had to manually be copied into the vendor folder.

@betawaffle The simplest solution if you're using your own source code is to make a vendor folder with the correct source, then set ```vendorSha256 = null;``` in your nix derivation. Alternatively, manually constructing the vendor directory within nix may also solve your problem.

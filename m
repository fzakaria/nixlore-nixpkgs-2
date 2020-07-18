From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.pandoc-sidenote: 0.19.0.0 -> 0.20.0.0, remove broken
Date: Sat, 18 Jul 2020 15:07:35 +0000
Message-ID: <93421.c660496551@nixpkgs.nixlore.dev>
In-Reply-To: <93421@nixpkgs.nixlore.dev>
References: <93421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93421#issuecomment-660496551
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@minijackson Thanks for trying to fix this up.

Normally we don't completely overwrite packages this way, since someone will have to remember to undo it when it is updated upstream.

The first thing I'd suggest you do is to create an issue upstream asking for a new release.  Normally package maintainers are pretty happy to make a new release for compatibility purposes.

If you make an issue on the upstream repo and the author doesn't reply, then we should try to fix this up in nixpkgs.

Normally we do it by just calling `fetchpatch` on a GitHub commit or PR that is implementing the compatibility fix upstream.  There should be a few examples of people doing this in the `configuration-common.nix` file.

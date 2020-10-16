From: "rsynnest" <rsynnest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Fri, 16 Oct 2020 07:26:42 +0000
Message-ID: <93327.c709876373@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-709876373
X-GitHub-Login: rsynnest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1 - not possible to search for which package contains a binary (e.g. where is sed?)

@vivook this is totally doable!  You can install [nix-index](https://github.com/bennofs/nix-index) which provides the `nix-locate` command which does exactly what you need. I discovered this via the very handy [Nix to Debian phrasebook](https://nixos.wiki/wiki/Nix_to_Debian_phrasebook)
```bash
curl -L https://nixos.org/nix/install | sh	# reinstall nix :)
nix-env -iA nixpkgs.nix-index			# install nix-index
nix-index					# build the index, takes a while (~5 minutes)
nix-locate --top-level --minimal --at-root --whole-name "/bin/sed"
# RESULTS:
# toybox.out
# gnused_422.out
# gnused.out
# busybox.out
```

Another cool approach is [comma](https://github.com/Shopify/comma), which transparently runs a nixpkgs binary without actually installing anything to the system. Great for trying stuff out. So in your case you would install comma then run `, sed --help`

You can also search packages the traditional way with `nix search`. You may have to get creative with such a short common name like "sed", but remember nix search also searches package descriptions. `nix search " sed"` (note the leading space) works great, returns 5 packages with the 2nd one being sed. Most things are much easier to find.

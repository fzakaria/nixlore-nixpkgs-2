From: "dereklhansen" <dereklhansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: insync-v3 server doesn't seem to start
Date: Tue, 26 Oct 2021 21:45:14 +0000
Message-ID: <139728.c952351935@nixpkgs.nixlore.dev>
In-Reply-To: <139728@nixpkgs.nixlore.dev>
References: <139728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139728#issuecomment-952351935
X-GitHub-Login: dereklhansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is caused by the Insync binaries expecting specific versions of some system libraries like glib. A similar problem has been reported on the Insync forums by a few Gentoo users. See https://forums.insynchq.com/t/segmentation-fault-core-dumped/16445 and https://forums.insynchq.com/t/segfault-libpython3-7m-so-1-0/16999. Since Insync releases are pegged to Ubuntu/Debian/Fedora releases, I'm not sure there's a good fix for this.

Fortunately, I was able to get insync v3 working in a nix-shell environment that is pinned to an earlier commit of nixpkgs (b49473e6679c733f917254b786bfac42339875eb). I uploaded a reproducible flake here: https://gist.github.com/dereklhansen/c293fed56dd5d3a201effa16d03dc687. The system icon shows up as a red circle, and native Wayland support doesn't work, but it seems fully functional other than that.

From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] linuxPackages.bcc: fix build
Date: Sat, 18 Sep 2021 22:25:01 +0000
Message-ID: <138465.c922382266@nixpkgs.nixlore.dev>
In-Reply-To: <138465@nixpkgs.nixlore.dev>
References: <138465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138465#issuecomment-922382266
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be tempted to say we just don't need btf kind float on nixos kernels (I had the same problem on another distro so have a patch to rip it off somewhere...), but they don't have btf enabled anyway so I'm assuming you're compiling your own kernels and then anything goes wrt. target version and you might need it...

Ultimately upstream libbpfland prefers embedding while distros prefer using distro's version of the lib so I don't really care either way, but I also don't see the harm in just upgrading glibc's kernel headers to 5.14 -- kernel headers are part of the userspace api which is guaranted to be stable, so there's no harm in being ahead of the running kernel version.

So /shrug, leaving it up to whoever can take this kind of decisions.

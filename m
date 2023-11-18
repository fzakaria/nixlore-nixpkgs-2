From: "mtalexan" <mtalexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `podman` package run-time requires `catatonit`, but isn't including it
Date: Sat, 18 Nov 2023 23:43:33 +0000
Message-ID: <243350.c1817679130@nixpkgs.nixlore.dev>
In-Reply-To: <243350@nixpkgs.nixlore.dev>
References: <243350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243350#issuecomment-1817679130
X-GitHub-Login: mtalexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Ubuntu 20.04 shipped with a very old and unmaintained podman, so installing the host version to get the config may have been configuring for catatonit as the default init when `--init` was used, and then requiring that to be present regardless of whether or not you used the init flag. 

Multiple installs to Ubuntu 22.04 have worked after massaging the `/usr/share/containers` config files the distro-provided version includes. Notably Ubuntu's podman config files no longer default to catatonit and don't install it as a dependency themselves anymore (possibly only in 22.04 though?).

Regardless, I'm blaming this on the config files I had to come up with.

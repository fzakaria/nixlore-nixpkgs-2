From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] hadoop: add aarch64 support
Date: Thu, 24 Feb 2022 16:59:33 +0000
Message-ID: <158613.c1050062159@nixpkgs.nixlore.dev>
In-Reply-To: <158613@nixpkgs.nixlore.dev>
References: <158613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158613#issuecomment-1050062159
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's how it was done before https://github.com/NixOS/nixpkgs/pull/141143

Building from source is not a good idea because
- maven central does not guarantee the same checksum for an artifact pulled from different mirrors
- the build process for hadoop will download multiple dynamically linked binaries that will get used at build time. I tried looping mvn build and patchelf, but some of these binaries are overwritten by a fresh copy of the unpatched binary during the subsequent run of maven
- if the end user wants to change their java version, it will force a very expensive full rebuild

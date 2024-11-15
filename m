From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: Replace package without rebuilding world
Date: Fri, 15 Nov 2024 01:12:28 +0000
Message-ID: <132749.c2477750507@nixpkgs.nixlore.dev>
In-Reply-To: <132749@nixpkgs.nixlore.dev>
References: <132749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132749#issuecomment-2477750507
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both of these are not really great options. pkgs.replaceDependencies doesn't work in all cases (I believe I tried replacing qtbase on a package a couple years ago and it either did nothing or broke the package); and system.replaceDependencies only works on NixOS and is a system-wide option, which means you can't use it from a shell or other derivation, and it will affect everything on the running system.

Guix has a clean way of doing this with grafts (https://guix.gnu.org/blog/2020/grafts-continued/ https://guix.gnu.org/manual/en/html_node/Security-Updates.html). There have been efforts to implement something similar in Nixpkgs (#10851) but it hasn't been updated in a long time.

From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Revive FreeBSD stdenv
Date: Thu, 07 Mar 2024 16:19:17 +0000
Message-ID: <254801.c1983885900@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801#issuecomment-1983885900
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can I hear more about that? My experience doing live fire testing of the versionless system has been nothing short of splendid. The only packages that put up a fight were python and gcc, and I have resolved both of them by providing the version number of userland (e.g. libc) as part of the triple even though the system double is unversioned.

The explicit goal of removing the version number from the double was to make it so that we don't have to maintain multiple systems. My understanding was that this is possible because FreeBSD has excellent kernel ABI backward compatibility, a fact that seems to be obscured by decades of misinformation. Rust, for example, distributes only a single unversioned FreeBSD distribution, and that seems to be working fine for them.

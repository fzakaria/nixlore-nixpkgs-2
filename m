From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change all packages from "name" to "pname"+"version", remove all uses of meta.version and meta.tag
Date: Tue, 04 Oct 2022 14:32:03 +0000
Message-ID: <103997.c1267100411@nixpkgs.nixlore.dev>
In-Reply-To: <103997@nixpkgs.nixlore.dev>
References: <103997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103997#issuecomment-1267100411
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a note all these PRs are making the fonts dependent on the compilers since it's using `stdenv` rather than `stdenvNoCC`
This won't lead to constant rebuilds because of the fixed output but it's still a concern as it bloats the build c̶l̶o̶j̶u̶r̶e̶ closure.

A true solution IMO would be having fetchers support pname & version or just leaving them alone, rather than using `stdenvNoCC.mkDerivation`

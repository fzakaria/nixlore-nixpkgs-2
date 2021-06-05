From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hashedMirrors are trusted return correct data
Date: Sat, 05 Jun 2021 14:26:08 +0000
Message-ID: <125792.c855247810@nixpkgs.nixlore.dev>
In-Reply-To: <125792@nixpkgs.nixlore.dev>
References: <125792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125792#issuecomment-855247810
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> except in the sub-case where people copy the hash from somewhere and make it build (and fail) to obtain the correct hash.

In my issue, tarballs.nixos.org *doesn't* have the hash in question but returns data anyways because it's been intercepted.

This would be even more problematic in the use-case you're describing because you'd get the hash of the bogus data at the end and be even more confused.

***

In the other issue efficiency was quoted as a downside to verifying the hashedMirror's content but couldn't we hash while downloading (e.g. `curl $url | tee $out | sha256sum`)? This way it'd be done concurrently and shouldn't impact much of anything.

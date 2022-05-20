From: "srpdt" <srpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.strings.toInt fails with zero padded integers
Date: Fri, 20 May 2022 12:31:58 +0000
Message-ID: <173228.c1132847801@nixpkgs.nixlore.dev>
In-Reply-To: <173228@nixpkgs.nixlore.dev>
References: <173228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173228#issuecomment-1132847801
X-GitHub-Login: srpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A: Add a note to the docs that leading zeros are not supported and possibly add a `lib.strings.stripLeadingZeros` function.
> 
> or
> 
> B: Add a `match "0*([[:digit:]]+)"` or `match "0*(.+)"` to `toInt` to filter out leading zeros.

Nix itself accepts integers with leading zeroes so it would probably be more intuitive for `toInt` to match that behaviour. Option B also has the benefit of behaving consistently across Nix versions.

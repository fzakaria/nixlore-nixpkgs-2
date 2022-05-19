From: "OneDeuxTriSeiGo" <OneDeuxTriSeiGo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.strings.toInt fails with zero padded integers
Date: Thu, 19 May 2022 19:59:53 +0000
Message-ID: <173228.c1132142156@nixpkgs.nixlore.dev>
In-Reply-To: <173228@nixpkgs.nixlore.dev>
References: <173228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173228#issuecomment-1132142156
X-GitHub-Login: OneDeuxTriSeiGo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. In that case I suppose the paths forward would be to either 

A: Add a note to the docs that leading zeros are not supported and possibly add a `lib.strings.stripLeadingZeros` function.

or

B: Add a `match "0*([[:digit:]]+)"` or  `match "0*(.+)"` to `toInt` to filter out leading zeros.

I suspect since it's such an uncommon edge case, option A would be preferable.

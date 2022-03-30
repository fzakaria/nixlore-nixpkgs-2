From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apple-m1 compiler optimisations for aarch64-darwin?
Date: Wed, 30 Mar 2022 11:31:18 +0000
Message-ID: <166401.c1083013989@nixpkgs.nixlore.dev>
In-Reply-To: <166401@nixpkgs.nixlore.dev>
References: <166401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166401#issuecomment-1083013989
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current flags come from https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-774757005 by @bobrik. 

> Is there any reason against setting arch to the string above?

Not that I know of.

> Secondly, is there any reason against setting `cpu = "apple-m1";` once llvm12 is default?

That does also sound like an improvement, and might even resolve the TODO items added in 4aa95e33121c (https://github.com/NixOS/nixpkgs/pull/115235#discussion_r626226534). We could probably handle llvm11 compatibility in the cc-wrapper as a special case, if it's still needed. I don't expect there to be a large difference between llvm11 and llvm12.

Though we made a concession to llvm11 to revert the new default setting of `-fno-common` (c99904e11307cbade607ad855a29f07694762f37). We'd either need to make the same change in llvm12, or progress https://github.com/NixOS/nixpkgs/pull/110571.

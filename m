From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Fri, 07 Oct 2022 14:58:25 +0000
Message-ID: <192548.c1271709000@nixpkgs.nixlore.dev>
In-Reply-To: <192548@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#issuecomment-1271709000
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the aarch64 comments! I should have written another comment to clarify the current status instead of just an edit. Currently sage tests pass on aarch64, but I needed to patch Sage like so: https://github.com/NixOS/nixpkgs/blob/3be405a031dcc259de0d53ff2adbb50c6247f3a6/pkgs/applications/science/math/sage/patches/copy-string-before-gap-leave.patch. I was a bit busy the last few days but I will upstream this patch to Sage soon. In particular, this changes two things:

* Sage was previously getting the C-style string backing GAP's text stream (which held the output of `ViewObj` or `Print`) and holding onto it past the `GAP_Leave` call. I fixed that by copying it to a Python string inside a `GAP_Enter/GAP_Leave` scope, otherwise I saw crashes.
* The above was not sufficient to fix all crashes. I also needed to move the `GAP_ValueGlobalVariable("ViewObj")` and `GAP_ValueGlobalVariable("Print")` calls inside the `GAP_Enter/GAP_Leave` block, otherwise I'd also see crashes.

I think I expressed myself badly before, but to clarify: You're absolutely right that narrowing the `GAP_Enter`/`GAP_Leave` blocks makes things worse. I had to make sure relevant things were "protected" by those blocks to avoid crashes.

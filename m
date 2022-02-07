From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: armTrustedFirmwareRK3399 (misc/arm-trusted-firmware/default.nix): incorrect license, should be unfreeRedistributable
Date: Mon, 07 Feb 2022 22:32:41 +0000
Message-ID: <148890.c1032002903@nixpkgs.nixlore.dev>
In-Reply-To: <148890@nixpkgs.nixlore.dev>
References: <148890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148890#issuecomment-1032002903
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replying first:

> It isn't a philosophical _change_; it corrects an oversight to bring licensing in line with longstanding policy.

When I said _change_ here in this context, I meant "the combination of both of these PRs" or "this issue". Given you've opened two separately PRs for this I want to avoid copying and pasting the same messages twice in both places and splitting the conversation... which you've already ended up doing, by replying with the exact same message (+ a bit in one of them) in both places.

Overall though, yeah, I think that's probably a reasonable stance to take. `meta.licenses` can't really encode the nuance that we would need to make this work well to encode what everyone is looking for.

I think the right thing to do in this case is:

1. Add a new parameter to the package (`unfreeIncludeHDCPBlob ? true`, or similar?)
2. If it's `false`, apply the patch to drop the blob.
3. If it's `true`, don't apply the patch, and *add* `unfreeRedistributable` to the list of meta.license. The argument you make that this shouldn't be considered `unfreeRedistributableFirmware` since it's a blob that runs on the CPU at high PL is probably reasonable.

That's the best compromise, I think: people who haven't opted in to nonfree will get told at buildtime that they're pulling in something they might not like (and they can opt out of the feature using an overlay), and we don't lose the functionality for people relying on it.

I specifically think this way around is better than flipping it off by default because it means that it's much more _noticable_ that you can't build and need to flip a flag - since it'll fail noisily and obviously - than it is to have some functionality missing, but WDYT?

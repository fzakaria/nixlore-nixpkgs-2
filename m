From: "logan12358" <logan12358@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: Unrecognized git object type: tag
Date: Sat, 13 Mar 2021 23:32:03 +0000
Message-ID: <114439.c798801869@nixpkgs.nixlore.dev>
In-Reply-To: <114439@nixpkgs.nixlore.dev>
References: <114439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114439#issuecomment-798801869
X-GitHub-Login: logan12358
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like this happens because the tag looks like a hash (i.e. contains only hexadecimal characters). Before #104714 this worked because `nix-prefetch-git`'s `checkout_hash` function worked (surprisingly) when a tag was passed as the `hash` argument. It might be better to specify `rev = "refs/tags/${lib.replaceStrings ["-"] [""] version)";` than to use the commit hash.

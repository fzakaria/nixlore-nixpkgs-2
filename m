From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoTarball: Normalize the fetched files to make hashes more stable?
Date: Wed, 09 Jun 2021 10:38:21 +0000
Message-ID: <121259.c857586248@nixpkgs.nixlore.dev>
In-Reply-To: <121259@nixpkgs.nixlore.dev>
References: <121259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121259#issuecomment-857586248
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the cargo-vendor package affects the FOD's hashes in `buildRustPackage`, then why doesn't `buildRustPackage` just use it's own static cargo-vendor package which is never to be updated.

If it really needs to be updated one day, than this update should be done carefully, including rechecking all outputs and possibly patching to ensure the outputs stay the same.
In case after an updated cargo-vendor, reproducibility cannot be ensured, then a new function `buildRustPackage_2` could be introduced containing the new cargo-vendor version, so people's hashes don't get changed accidentally and updating to the new logic becomes an intentional process.

Despite I'm not really affected by it, I think this topic should be taken care of by all means. It seem to be a unpleasant experience for maintainers and I feel the whole rust hash mismatch topic has dragged FODs in general into a bad light community wide.

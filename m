From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should `security.pki.caCertificateBlacklist` warn instead of error when encountering certificates not in the trust store?
Date: Sun, 01 Nov 2026 21:42:05 +0000
Message-ID: <249080.c6564292599@nixpkgs.nixlore.dev>
In-Reply-To: <249080@nixpkgs.nixlore.dev>
References: <249080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249080#issuecomment-6564292599
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--distrust_bundle_input` doesn't really factor into this - any certs you provide there end up added to the cert store and then explicitly distrusted, so it doesn't really have the same problem and is useful for e.g. intermediates, because then you can keep root trust and drop the intermediate... on systems which can support that - so software that consumes the trust bundle that includes trust rules. upki will hopefully make this better, but we're not there yet.

TBH I think it's a better UX than listing the names of the certs, but it's not in a release nor exposed as an option yet, in part due to the drawbacks.

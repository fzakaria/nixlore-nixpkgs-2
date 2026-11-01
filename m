From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should `security.pki.caCertificateBlacklist` warn instead of error when encountering certificates not in the trust store?
Date: Sun, 01 Nov 2026 21:12:43 +0000
Message-ID: <249080.c6563958839@nixpkgs.nixlore.dev>
In-Reply-To: <249080@nixpkgs.nixlore.dev>
References: <249080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249080#issuecomment-6563958839
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving the discussion from https://github.com/NixOS/nixpkgs/issues/576485#issuecomment-6563767925 to here:

@lukegb In your newer feature `--distrust_bundle_input` you already support lenient-ness, right?

It seems cleanest to me to just add a flag that makes the name-based check lenient, and then have both `caCertificateBlacklistFailOnNonexistent` for strong and `caCertificateBlacklist` for lenient.

Then users can choose if they want to fail hard on absence or just "add to blacklist" behaviour.

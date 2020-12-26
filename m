From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: init at 4.4.1
Date: Sat, 26 Dec 2020 01:53:45 +0000
Message-ID: <107599.c751308570@nixpkgs.nixlore.dev>
In-Reply-To: <107599@nixpkgs.nixlore.dev>
References: <107599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107599#issuecomment-751308570
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I at least tried forcing ovftool to use OpenSSL 1.1 and testing by signing a .ova file. It seems to _specifically_ want to use 1.0.2 rather than 1.1. I can sign an OVA if it depends on OpenSSL 1.0.2, but bait-and-switch to 1.1 makes ovftool crash.

strace shows it looking for 1.0.2 - since our OpenSSL 1.0.2 is named 1.0.0, symlinking that into lib seemed to satisfy it. But lying it to it and symlinking 1.1 as 1.0.2 makes it look elsewhere and eventually give up/abort.

This gives us a couple options if we don't want to add new dependencies on insecure libraries:

- Use VMWare's OpenSSL. VMWare bundles an OpenSSL 1.0.2 .so with ovftool, but I deliberately didn't copy it into $out because we can provide one ourselves. It seemed better to warn users of using an old OpenSSL version by forcing them to use NIXPKGS_ALLOW_INSECURE or similar.
- Maybe try [openssl-compat](https://wiki.openssl.org/index.php/OpenSSL_1.1.0_Changes#Downloads)? Do we have any other packages that need to do this?

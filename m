From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.certifi: allow not overriding ca bundle
Date: Fri, 16 Jun 2023 14:50:14 +0000
Message-ID: <238091.c1594820450@nixpkgs.nixlore.dev>
In-Reply-To: <238091@nixpkgs.nixlore.dev>
References: <238091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238091#issuecomment-1594820450
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, https://github.com/Syncplay/syncplay/blob/master/syncplay/client.py#L850-L851

They load the file with pem, which is fine, but then pass things into twisted.internet.ssl.Certificate, which will blow up if its an OpenSSLTrustedCertificate since the format is different.

In any case, doing this directly without teaching the underlying thing what the trust bits _mean_ is dangerous, since we include the `TRUSTED CERTIFICATE` bits (but no normal `CERTIFICATE`) for certificates we're *un*trusting: https://github.com/lukegb/buildcatrust/blob/main/buildcatrust/certstore_output.py

I think we could tweak syncplay in this case not to do this (and only try to parse pem.Certificate into a twisted Certificate), but we should probably also provide an escape hatch to make this less annoying.

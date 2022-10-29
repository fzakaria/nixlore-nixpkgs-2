From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Updating OpenSSL breaks Nextcloud server 23/24/25 side encryption due to RC4 deprecation
Date: Sat, 29 Oct 2022 14:06:29 +0000
Message-ID: <197726.c1295846832@nixpkgs.nixlore.dev>
In-Reply-To: <197726@nixpkgs.nixlore.dev>
References: <197726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197726#issuecomment-1295846832
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 I have some code that adds the workaround (1) above-mentioned for OpenSSL 3, that I am still testing, will do a PR soon.
Another workaround (2) is to use a OpenSSL extension linked against OpenSSL 1.1.1q for PHP, will do a PR for this soon too.

In all the cases, upgrading to NextCloud 25 is dangerous at the moment, I'd advise to:

- either, apply workaround (1) by default for NextCloud (we are already building an environment on the top of the `phpPackage`, we can override openssl extension there)
- either, apply workaround (2) by default for NextCloud

- write a release note *NOW* regarding OpenSSL and RC4 NextCloud encryption (?)
- make this issue a release blocker for 22.11? (cc @mweinelt)

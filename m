From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: enable tests
Date: Mon, 22 Nov 2021 16:24:26 +0000
Message-ID: <144762.c975694858@nixpkgs.nixlore.dev>
In-Reply-To: <144762@nixpkgs.nixlore.dev>
References: <144762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144762#issuecomment-975694858
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's surely related to the way we rebuild libunbound to avoid its dependency on openssl.  Note: the failing symbol [seems](https://github.com/NLnetLabs/unbound/blob/release-1.13.2/dnstap/dtstream.c#L1304) conditioned on openssl support.  That's a bit fragile approach in principle, and apparently with added features (getting into configureFlags on that rebuild) and with the tests it finally breaks.

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.certifi: Update and use system ca-bundle
Date: Fri, 09 Dec 2022 10:27:47 +0000
Message-ID: <205127.c1344127152@nixpkgs.nixlore.dev>
In-Reply-To: <205127@nixpkgs.nixlore.dev>
References: <205127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205127#issuecomment-1344127152
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happens because of the dummy NIX_SSL_CERT_FILE path passed in from `stdenv/generic/setup.sh`. Two solutions two this.

- Unset `NIX_SSL_CERT_FILE` in `preCheck`
- Pass `cacert` into `checkInputs`, because its setup script sets up the variable correctly

I think unsetting is fine.

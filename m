From: "midnightveil" <midnightveil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: If a certificate is provisioned with DNS-01 rather than HTTP-01 challenge, nginx still creates the HTTP-01 challenge endpoint
Date: Sat, 05 Aug 2023 11:43:35 +0000
Message-ID: <235128.c1666481489@nixpkgs.nixlore.dev>
In-Reply-To: <235128@nixpkgs.nixlore.dev>
References: <235128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235128#issuecomment-1666481489
X-GitHub-Login: midnightveil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, setting `acmeRoot = null`; only seems to remove the `root /var/lib/acme/acme-challenge` line from the nginx configuration, not the entire `location {}` block.

The DNS-01 challenge & provisioning *does work* -- this was mostly a (minor) bug report as the HTTP-01 path is needlessly generated in the nginx config.

(I am using a wildcard cert, and **not** using `security.acme.defaults.XXX` for setting dnsProvider settings.)

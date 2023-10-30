From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riemann_c_client: Optional TLS support & other changes
Date: Mon, 30 Oct 2023 23:04:47 +0000
Message-ID: <243131.r1705206987@nixpkgs.nixlore.dev>
In-Reply-To: <243131@nixpkgs.nixlore.dev>
References: <243131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243131#pullrequestreview-1705206987
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've recieved merge access since i reviewed this. Rebuilding on current master...

Result of `nixpkgs-review pr 243131` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- collectd

  5 packages built:

- riemann_c_client
- riemann_c_client.bin
- riemann_c_client.dev
- syslogng
- syslogng.man

The `collectd` failure [also happens on master](https://hydra.nixos.org/build/238910489), with the same error.

The following also build:

* `riemann_c_client.override { withWolfSSL = true; })`
* `riemann_c_client.override { withGnuTLS = true; })`
* `riemann_c_client.override { withJSON = false; })`

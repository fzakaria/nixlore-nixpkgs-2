From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-api: 0.19.2 -> 0.20.1
Date: Fri, 28 Oct 2022 13:26:49 +0000
Message-ID: <198264.r1160064887@nixpkgs.nixlore.dev>
In-Reply-To: <198264@nixpkgs.nixlore.dev>
References: <198264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198264#pullrequestreview-1160064887
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This [breaks PostgreSQL with sockets](https://matrix.to/#/!dCRiCiLaCCFVNlDnYs:matrix.org/$Afw9kbLRkR0YTEommWOjaksopccAVHq36ubASzwCCqs?via=matrix.org&via=lounge.wtf&via=monero.social).

The following seems to work as workaround:

```nix
VIKUNJA_DATABASE_HOST = ":5432";
VIKUNJA_DATABASE_SSLROOTCERT = "&host=/run/postgresql";
```

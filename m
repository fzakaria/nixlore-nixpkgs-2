From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `tests.systemd-networkd` occasionally breaks
Date: Sun, 30 Aug 2020 17:57:05 +0000
Message-ID: <96642.c683450432@nixpkgs.nixlore.dev>
In-Reply-To: <96642@nixpkgs.nixlore.dev>
References: <96642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96642#issuecomment-683450432
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is coming from the private key (/run/wg-priv), for some
reason, it looks like networkd is sometimes trying to load it to
wireguard before the systemd tmpfile gets linked.

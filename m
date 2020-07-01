From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networkd: cannot use the option DNSDefaultRoute=
Date: Wed, 01 Jul 2020 07:47:49 +0000
Message-ID: <91761.c652253671@nixpkgs.nixlore.dev>
In-Reply-To: <91761@nixpkgs.nixlore.dev>
References: <91761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91761#issuecomment-652253671
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually, systemd upstream tends to keep old names for backwards compat (but removes them from the docs). This is mostly to not silently break units written while an older systemd was around.

Being able to use the docs to generate some of the field name validators sounds nice. We'd a bit more strict on not supporting "maintance-mode only config", but nudging people to not use config keys anymore that arent documented probably isn't a bad idea either ;-)

Regarding https://github.com/NixOS/nixpkgs/commit/aa251bbc3e39e19cb9a897793e66d6d3edb940d6: I assume there was some confusion between Match.OriginalName and Link.Name. I don't think `Link.OriginalName` is a valid field (or ever was (?)), so we shouldn't allow it IMHO.

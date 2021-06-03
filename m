From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: use one line per IP in /etc/hosts
Date: Thu, 03 Jun 2021 11:54:18 +0000
Message-ID: <119236.c853811790@nixpkgs.nixlore.dev>
In-Reply-To: <119236@nixpkgs.nixlore.dev>
References: <119236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119236#issuecomment-853811790
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a good reason why we're even filling `/etc/hosts`, given that there's `nss-myhostname`, which Does The Right Thing?

nss-myhostname only applies on system with nscd enabled, and there's valid [reasons](https://github.com/NixOS/nixpkgs/issues/55276#issuecomment-740656839) to not have it enabled. In that case, `/etc/hosts` provides a fallback.

Also, there's some Go binaries that don't use nss at all, but parse `/etc/hosts`. I'd think having an empty `/etc/hosts` is way more invasive than changing our `hostname` implementation.

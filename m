From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Requiring `hostname` to be a single domain label is fairly heavy handed for some networks
Date: Sun, 23 Nov 2025 23:04:19 +0000
Message-ID: <94011.c3568436151@nixpkgs.nixlore.dev>
In-Reply-To: <94011@nixpkgs.nixlore.dev>
References: <94011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94011#issuecomment-3568436151
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt thanks for testing! Everything is working fine, so I'm not sure what caused the behavior described by @arianvp (possibly now that the NIS domain isn't being set, DHCP can't override it?)

In any case, removing `domain`/`fqdn` wouldn't make sense if `domain` is actually still being used. I think the best way to allow FQDN `hostName`s would be allowing either a multi-part `hostName` or a single-part `hostName` plus `domain` (like the current behavior), and setting `fqdn` accordingly, since that would also follow systemd's "single DNS label or an FQDN" definition the best. I'll make a PR to do that and track anything that could break.

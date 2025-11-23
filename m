From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Requiring `hostname` to be a single domain label is fairly heavy handed for some networks
Date: Sun, 23 Nov 2025 21:31:29 +0000
Message-ID: <94011.c3568355936@nixpkgs.nixlore.dev>
In-Reply-To: <94011@nixpkgs.nixlore.dev>
References: <94011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94011#issuecomment-3568355936
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't dug too deep into it, but as of https://github.com/NixOS/nixpkgs/commit/8e70f11f887a1e399990374b7ba1c40799a9a753 the options seem to only be used within nix and have no actual effect if set without something else externally using them

This is actually incorrect, it's still used for `networking.hosts` to make `hostname --fqdn` work:

https://github.com/NixOS/nixpkgs/blob/466424bb8dd9e186dede64ac030aa3c8cf32f63a/nixos/modules/config/networking.nix#L177-L179

Though I'm not sure how that reconciles with 8e70f11f887a1e399990374b7ba1c40799a9a753's "There is no canonical way to set a system domain name any longer." - cc @mweinelt?

Also, I haven't tested this myself, but if what @arianvp said earlier is true:

> You'd expect `hostname -f` to return `hello.my-domain.com` but it actually returns `hello.my.configured.domain.in.dhcp.option-set.vpc` (If one configures EC2's DHCP server to broadcast the domain name over DHCP)

Then setting the `hostName`+`domain` FQDN in `/etc/hosts` like this isn't actually doing its job in all cases.

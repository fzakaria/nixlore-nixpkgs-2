From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Requiring `hostname` to be a single domain label is fairly heavy handed for some networks
Date: Wed, 12 Nov 2025 06:25:50 +0000
Message-ID: <94011.c3520248925@nixpkgs.nixlore.dev>
In-Reply-To: <94011@nixpkgs.nixlore.dev>
References: <94011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94011#issuecomment-3520248925
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm @flokli @arianvp I have some free time I could dedicate to this, assuming the change is still wanted. But I'd also like to raise another point: should we even keep `domain` and `fqdn` at all?

I haven't dug too deep into it, but as of https://github.com/NixOS/nixpkgs/commit/8e70f11f887a1e399990374b7ba1c40799a9a753 the options seem to only be used within nix and have no actual effect if set without something else externally using them, and if `hostName` could be an FQDN it would make things even more confusing. 

Don't get me wrong, I understand the utility and am using `domain` pretty extensively in my configs as it stands, but I think its functionality could be served just as well by a user-defined option. There is a lot of stuff using `domain`/`fqdn` in nixpkgs (mostly for option defaults, which I think could just be unset or set to `hostName`), but I'd be willing to at least try going through and fixing everything. Obviously there's still a lot to work out like how to handle the (probably very long) transitional grace period, but that can be solved later - for now I mostly just want to know whether removing `domain`/`fqdn` is something even worth attempting or completely out of the question (which to be fair, would be very understandable). At this stage it's just an idea.

Either way, even if we decide to keep `domain`/`fqdn` I'll go through and track all the current usages to make sure everything still works with FQDN `hostName`s since this issue's been bugging me for a while.

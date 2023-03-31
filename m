From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] k3s_1_23: remove; k3s_1_24: remove; k3s_1_25: remove
Date: Fri, 31 Mar 2023 13:58:46 +0000
Message-ID: <222604.c1491968312@nixpkgs.nixlore.dev>
In-Reply-To: <222604@nixpkgs.nixlore.dev>
References: <222604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222604#issuecomment-1491968312
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt 

I agree that that flow makes sense as one possible resolution, but I think that flow still would mean we'd keep all supported versions on unstable, and then only trim when we cut actual release branches.

To illustrate, let's again consider a 23.11 release, and let's assume we cut it with only k3s 1.29.

For someone to successfully upgrade from 23.05, originally cut with k3s 1.26, that means we would have had to backport 1.27 and 1.28 to 23.05.

If we backport those to 23.05, that means we also have a duty to backport further patch releases to those minor releases as long as they're supported, not the least of which because sometimes patch releases fix bugs in upgrading to the next release.

To backport those patch releases, I think that means we'd realistically want to also be maintaining those on unstable.

So, in that scenario, we'd have:

23.05 -- 1.26 (original release version), 1.27 (backported), 1.28 (backported)
23.11 -- 1.29 (original release version)
unstable -- 1.27 (as long as it's supported, so we can backport to 23.05), 1.28 (ditto), 1.29 (for backporting to 23.11)

(with 1.26 absent from unstable since it no longer will receive upstream updates once 1.29 is around)

Does that seem like a reasonable option? Is there a better way to handle this?
Should we instead prefer to backport directly to release branches for older versions without those patches ever hitting unstable directly?

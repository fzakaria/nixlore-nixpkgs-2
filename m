From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metabase: 0.38.0 -> 0.41.4
Date: Sat, 11 Dec 2021 16:01:54 +0000
Message-ID: <150151.c991694094@nixpkgs.nixlore.dev>
In-Reply-To: <150151@nixpkgs.nixlore.dev>
References: <150151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150151#issuecomment-991694094
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it makes sense to update Metabase for all channels due to state migrations involved (similarly to how we keep servers such as GitLab, Discourse, Nextcloud and Synapse on the same version across all channels).

However, looking at changes between 0.38.0 and 0.41.4 there technically is a breaking change - Internet Explorer 11 is no longer supported by Metabase (since 0.40.0). This may be acceptable however - many applications already don't support IE11 already (including cloud ones such as Google Apps or Office 365 where it's not really possible to avoid updates), so organizations were already pretty much forced to not use IE11 for everything. Internet Explorer has 0.5% usage share according to StatCounter, and I suspect a lot of that is bots claiming to be IE11. I don't think it should block backport due to importance of this security fix.

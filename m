From: "jdheyburn" <jdheyburn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: Omit `--adapter` from invocations if `null` supplied
Date: Sun, 02 Jan 2022 18:33:39 +0000
Message-ID: <153147.c1003756976@nixpkgs.nixlore.dev>
In-Reply-To: <153147@nixpkgs.nixlore.dev>
References: <153147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153147#issuecomment-1003756976
X-GitHub-Login: jdheyburn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for tagging me!

Since the goal here is to allow for JSON configs to be used, then I think we should omit `--adapter` altogether when `caddyfile` is the adapter since that is the implied adapter to use when one is not specified. Not sure if any other caddy-ers would like to weigh their opinion on this.

IMO I would prefer the default value be `null` (I prefer that syntax), and only specify `--adapter` if the user did. But I agree with the above that this change in particular should be staged, if that is something we want to do. 

> (only explicitly applying a config adapter if you specify an --adapter argument, otherwise deciding between caddyfile and JSON based on the filename).

I like this, Caddy already knows how to parse Caddyfile and JSON configs without explicitly defining adapter - let's keep to that.

Mentioning dwf's issue #153142 to close the loop there.

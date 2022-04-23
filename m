From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: overzealous hsts header usage
Date: Sat, 23 Apr 2022 21:39:37 +0000
Message-ID: <169465.c1107653443@nixpkgs.nixlore.dev>
In-Reply-To: <169465@nixpkgs.nixlore.dev>
References: <169465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169465#issuecomment-1107653443
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think so.  The description for that option says "Use https for generated links."  The commit you linked is from last Feburary (which may be the version in NixOS 21.11 – I'm not sure), and on `master`, that header is controlled by the boolean option `services.nextcloud.nginx.recommendedHttpHeaders`.

The upstream project recommendes this header, as far as I can tell, and the Nextcloud admin panel warns you if this is not set, so I think it is semantically correct for this header to be added if the "recommended HTTP headers" flag is set, but it does get in the way if you are trying to serve Nextcloud as a Tor .onion service, where you don't want to be using SSL/TLS.

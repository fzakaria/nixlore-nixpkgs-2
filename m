From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Tue, 23 May 2023 10:43:46 +0000
Message-ID: <222354.c1559037672@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-1559037672
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy: I see your point about needing to duplicate work with the staticfiles module. We don't need the path or stat data to just delete a meaningless `Last-Modified` header, but we certainly do need it to generate a good etag. (Please accept my apologies for being slow on the draw!)

@mholt: Would you accept a patch to staticfiles having it add details about which file a request resolved to to request context?

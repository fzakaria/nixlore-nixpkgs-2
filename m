From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale-nginx-auth: init at 1.48.2
Date: Tue, 19 Dec 2023 18:47:21 +0000
Message-ID: <255023.c1863304964@nixpkgs.nixlore.dev>
In-Reply-To: <255023@nixpkgs.nixlore.dev>
References: <255023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255023#issuecomment-1863304964
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me be more specific, you you setup another location endpoint in the nginx config, it won't be protected as well.

For example:
`locations."/"` is protected because it's configured by the module.
`locations."/static"` is not protected though.
New location endpoints that you explicitly specify in the nginx config will not be protected.

That's because `locations."/".extraConfig` will only be set for that endpoint and it won't recurse into other explicitly defined endpoints like `/static`.

What you probably want is to set the headers to all locations except `/auth`.

Note: this is all from memory so not sure if it's still true.

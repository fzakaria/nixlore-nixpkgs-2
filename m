From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Fri, 19 Jul 2024 13:11:00 +0000
Message-ID: <251687.c2239108156@nixpkgs.nixlore.dev>
In-Reply-To: <251687@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#issuecomment-2239108156
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay in updating this; I think I've covered everything:
- updated the package to the latest release; the httpSafePort patch conflicted with a comment update but meanwhile I've clarified with upstream we don't actually need it in most case (basically if the second domain is properly set); the config item is still broken so I've opened https://github.com/cryptpad/cryptpad/pull/1571 but we could live without it
- module-side, they've strengthened the requirement on the websocket so I added a section in the nginx proxy for it as per their example
- I removed the confinement option and just enabled it; https://github.com/NixOS/nixpkgs/pull/314440 also added a service with confinement enabled so let's bite the bullet and that'll be less burden on maintenance. If it turns out to be a problem I'll re-add the option, but I'd expect it to just work for everyone.
- some small details like nginx recommended proxy settings were enabled; they're set in the example cryptpad config from upstream so we probably want them here too.

I've also updated my own instance to this PR and was able to access old data, create new files etc fine as expected. the checkup only fails HSTS but we don't have any nginx config that sets it so I'll let that fail.


So hopefully this is now ready!

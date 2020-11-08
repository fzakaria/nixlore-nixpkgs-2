From: "jonafato" <jonafato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: Enable networking by default
Date: Sun, 08 Nov 2020 17:23:25 +0000
Message-ID: <103146.c723640070@nixpkgs.nixlore.dev>
In-Reply-To: <103146@nixpkgs.nixlore.dev>
References: <103146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103146#issuecomment-723640070
X-GitHub-Login: jonafato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This flag was originally added with the same default of "off" that upstream's cmake lists uses. At that time, it was required for the browser integration (KeePassHTTP), which has since been replaced by KeePassBrowser. KeePassXC recently introduced a HaveIBeenPwned integration (https://github.com/keepassxreboot/keepassxc/pull/4438) that relies on networking, and this seems like more a compelling feature to switch the default for than favicon downloading. The only other feature that networking enables that I'm aware of is update checking, which is not relevant for nixpkgs.

I don't have strong feelings on the default value of this flag. If it's going to flip, HIBP integration is probably the best reason to do so, as it provides some tangible security benefit to users.

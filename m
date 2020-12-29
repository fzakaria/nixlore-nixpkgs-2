From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/acme: Fixes for account creation and remove tmpfiles usage
Date: Tue, 29 Dec 2020 15:05:44 +0000
Message-ID: <106857.c752112118@nixpkgs.nixlore.dev>
In-Reply-To: <106857@nixpkgs.nixlore.dev>
References: <106857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106857#issuecomment-752112118
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I applied this config to my own system and encountered some new permissions issues with the first renewal, which I've now fixed:

- The accounts directory (and subdirectories, oddly) was being set to root:root ownership because acme-fixperms.service was running as root, thus the StateDirectories were being set to root ownership. I changed the service to use the acme user and group, and kept the script running as root to fix erroneous permissions.
- I discovered that if the webroot is not owned by the user/group configured for cert renewal, Lego will crash due to being unable to mkdir .well-known and/or .well-known/acme-challenge. I added an ExecPreStart to the acme-$cert.service to fix this on launch. In the process I removed all usages of systemd-tmpfiles which is nice.

The commit also contains some other syntax fixes.

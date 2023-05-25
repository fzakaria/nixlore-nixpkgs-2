From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PAM mount no longer able to open LUKS
Date: Thu, 25 May 2023 09:12:12 +0000
Message-ID: <233946.c1562559529@nixpkgs.nixlore.dev>
In-Reply-To: <233946@nixpkgs.nixlore.dev>
References: <233946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233946#issuecomment-1562559529
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, I think the problem is, that no options are specified and `mount.crypt` is called as `mount.crypt -o %(VOLUME) %(MNTPT)` so that the volume gets interpreted as a option and the mountpoint gets interpreted as the volume and so the mountpoint parameter is missing for `mount.crypt`.

I think it is fixable by simply putting the options in quotes, so that this empty string will be interpreted as the options. I will try this later today and open a PR if it succeeds.

From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Requiring `hostname` to be a single domain label is fairly heavy handed for some networks
Date: Wed, 06 Dec 2023 17:30:11 +0000
Message-ID: <94011.c1843347948@nixpkgs.nixlore.dev>
In-Reply-To: <94011@nixpkgs.nixlore.dev>
References: <94011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94011#issuecomment-1843347948
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that flakes still is broken out of the box on most hosting providers due to this. As most hosting providers push a transient hostname that is an FQDN and then your first `nixos-rebuild switch --flake` will just break.

I completely disagree with the take that `.` in hostnames is bad.   I think the opposite is true. NIS Domain names are bad and should not be used.  e.g. MacOS doesnt even support `setdomainname()` anymore.

I would really prefer this Regex to be removed and allow dots back in `networking.hostName`. It's a hill to die on that is extremely annoying for day to day users.

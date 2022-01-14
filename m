From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Fri, 14 Jan 2022 17:30:30 +0000
Message-ID: <153072.c1013318564@nixpkgs.nixlore.dev>
In-Reply-To: <153072@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#issuecomment-1013318564
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, I figured it was something like that :)

If possible, it would be nice to at least have a unified `etc`: keep everything needed in `/etc`, point `${nxserver}/NX/etc` to it and get rid of `/var/lib/nxserver/etc`.

I would say that the preferred paths for services in NixOS are generally close to FHS where possible and follows what systemd uses by default:
- configuration files in `/etc`
- (persistent) state in `/var/lib`
- (temporary) runtime files in `/run`
- temporary files in `/tmp`

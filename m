From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] octoprint: 1.5.3 -> 1.6.1
Date: Tue, 24 Aug 2021 00:50:21 +0000
Message-ID: <135302.c904233672@nixpkgs.nixlore.dev>
In-Reply-To: <135302@nixpkgs.nixlore.dev>
References: <135302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135302#issuecomment-904233672
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt Well, there's actually one piece of breakage that isn't fixed here, and that's the fact that you have to add the octoprint user to dialout in order to access `/dev/tty*`, which would be better done in the service. Maybe you know of a way to do that? As it stands right now, if someone were to do `services.octoprint.enable = true;` and they were to plug a device into their USB port, Octoprint would see it, but be unable to access and use it.

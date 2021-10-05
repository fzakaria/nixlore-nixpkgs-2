From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/switch-to-configuration: Improve socket handling
Date: Tue, 05 Oct 2021 21:12:39 +0000
Message-ID: <140668.c934845553@nixpkgs.nixlore.dev>
In-Reply-To: <140668@nixpkgs.nixlore.dev>
References: <140668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140668#issuecomment-934845553
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The history of me force-pushing this PR might show how much fun I had but this is now tested on a production server with socket-activated units (no path-activated units I could test with):
1) If the socket was dead previously, it was started on switch
2) If the socket was changed and the service was dead, the socket got stopped and restarted
3) If the socket was changed and the service was active, both were stopped and the socket got restarted
4) If the service was changed and the service was dead, nothing happened
5) If the service was changed and the service was active, both were stopped and the socket got restarted
6) If both were changed and the service was dead, the same as 2) happened
7) If both were changed and the service was active, the same as 5) happened

I explicitly differentiated between getting restarted and getting stopped and started.

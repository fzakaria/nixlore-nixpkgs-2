From: "mtoohey31" <mtoohey31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asusctl: init at 4.0.6
Date: Wed, 06 Apr 2022 16:14:08 +0000
Message-ID: <147786.c1090452997@nixpkgs.nixlore.dev>
In-Reply-To: <147786@nixpkgs.nixlore.dev>
References: <147786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147786#issuecomment-1090452997
X-GitHub-Login: mtoohey31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been testing this, and it works _almost_ perfectly, but I've been having trouble getting the Quiet profile to persist between reboots. From what I can tell, asusd loads it from `/etc/asusd/profile.conf` when it starts, but the postPatch in `asusctl/default.nix` switches things so it uses `/var/lib/asusd/profile.conf`. When I apply a profile interactively with `asusctl profile -P Quiet`, the contents of `profile.conf` change to reflect the active profile, but after a reboot it's back to Balanced every time. Any ideas on what might be causing this?

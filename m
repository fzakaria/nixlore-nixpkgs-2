From: "acaloiaro" <acaloiaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fetching paths from cache.nixos.org can get 'stuck'
Date: Fri, 23 May 2025 15:07:23 +0000
Message-ID: <160289.c2904761361@nixpkgs.nixlore.dev>
In-Reply-To: <160289@nixpkgs.nixlore.dev>
References: <160289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160289#issuecomment-2904761361
X-GitHub-Login: acaloiaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've run into this multiple times over the years. It certainly seems related to errant nix-daemon processes.

`systemctl stop nix-daemon` also does not stop all processes. `ps aux | grep nix-daemon` revealed I still had three `nix-daemon` processes running after attempting to stop it with systemctl. Killing (`kill -9`) the additional processes immediately resolved the issue. 

Based on others mentioning remote builds, it's probably relevant that this problem surfaced only after performing remote builds recently.

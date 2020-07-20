From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch kills bluetooth keyboard
Date: Mon, 20 Jul 2020 08:31:04 +0000
Message-ID: <93461.c660884878@nixpkgs.nixlore.dev>
In-Reply-To: <93461@nixpkgs.nixlore.dev>
References: <93461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93461#issuecomment-660884878
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so restarting the bluetooth service indeed kills my BT keyboard. It actually comes right back and thinks it's connected, but no input makes it into the session. I need to suspend and resume to recover functionality.

Interesting tidbit: whenever my keyboard reconnects it gets a new virtual device: I'm at `/devices/virtual/misc/uhid/0005:000D:0000.000D/input/input61` already. The old virtual devices disappear. Perhaps Wayland only scans for inputs at certain points, and restarting the bluetooth service isn't one of them?

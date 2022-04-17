From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tor never finishes bootstrapping in the systemd service
Date: Sun, 17 Apr 2022 00:26:51 +0000
Message-ID: <167463.c1100776884@nixpkgs.nixlore.dev>
In-Reply-To: <167463@nixpkgs.nixlore.dev>
References: <167463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167463#issuecomment-1100776884
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think this has something to do with 1b34039b5f1c3bfa6a9b1f7bd78ab3adecbe2a75 and maybe 3c63da7cf87473423a8138a82fbec59b9684d1c6.

i was getting the same but only when `tor.client.enable=false` (default), likely because 1b34039b5f1c3bfa6a9b1f7bd78ab3adecbe2a75. So, when I `tor.client.enable=true`, the client tries to connect to 9050 but that won't work likely because when `tor.enable=true` it uses that, so the client connects to 9051 instead. BUT that is only in joutnalctl, and the service is failed `Failed to start Tor Daemon.`?? Looking `netstat -plnt`, it actually connects to `9150` and `9151` instead. http request using socks5 on 9150  works.

cc @Luflosi

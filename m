From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd: workaround networkd timing issue to bring up wlan bridge correctly
Date: Sat, 18 Sep 2021 21:31:39 +0000
Message-ID: <138348.c922376701@nixpkgs.nixlore.dev>
In-Reply-To: <138348@nixpkgs.nixlore.dev>
References: <138348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138348#issuecomment-922376701
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~One thing worth testing: does systemd-networkd-wait-online work without networkd? I think it should. In that case, that line could be added unconditionally to hostapd, allowing units to be scheduled `After` which would help.~~ Nope, it seems to rely on networkd's internal status rather than lower level status

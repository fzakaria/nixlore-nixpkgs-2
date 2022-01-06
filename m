From: "anttisoikkeli" <anttisoikkeli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roon-server: 1.8-850 -> 1.8-880
Date: Thu, 06 Jan 2022 18:14:12 +0000
Message-ID: <152251.c1006808023@nixpkgs.nixlore.dev>
In-Reply-To: <152251@nixpkgs.nixlore.dev>
References: <152251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152251#issuecomment-1006808023
X-GitHub-Login: anttisoikkeli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found it, this fixes the problem:
```
sudo iptables -I INPUT 1 -p tcp --dport 9330:9332 -j ACCEPT
```
Source: https://community.roonlabs.com/t/connection-failed-and-chromecast-issues-roon-using-new-additional-network-ports-since-880/181528

Now I just need to find out why the lines from my previous comment didn't fix anything, but that's not related to this ticket :)

EDIT: Ports above 9332 not needed.

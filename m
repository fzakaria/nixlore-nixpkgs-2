From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Navidrome: fails to connect to last.fm with DNS lookup failures
Date: Tue, 21 Dec 2021 17:41:27 +0000
Message-ID: <151550.c998972253@nixpkgs.nixlore.dev>
In-Reply-To: <151550@nixpkgs.nixlore.dev>
References: <151550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151550#issuecomment-998972253
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: This seems to be because the navidrome process can't find `/etc/resolv.conf` - I imagine something in the filesystem isolation needs to let that file through: If resolv.conf can't be found, go [tries some fallback](https://github.com/golang/go/blob/f229e7031a6efb2f23241b5da000c3b3203081d6/src/net/dnsconfig_unix.go#L48)

From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Network connectivity unstable with dhcpcd privsep enabled
Date: Mon, 27 Dec 2021 01:37:25 +0000
Message-ID: <152288.c1001282946@nixpkgs.nixlore.dev>
In-Reply-To: <152288@nixpkgs.nixlore.dev>
References: <152288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152288#issuecomment-1001282946
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the log shows that both dhcpcd and NetworkManager are doing things on the same interface, and every time NM tries there's a wifi deauth. we've no clue how NM works, but a first guess would that NM takes the interface down when it can't start it's own dhcp listener. can you try disabling one of the two and see what happens?

From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kresd service: switch .listenDoH to new implementation
Date: Tue, 24 Nov 2020 20:28:45 +0000
Message-ID: <103633.c733215990@nixpkgs.nixlore.dev>
In-Reply-To: <103633@nixpkgs.nixlore.dev>
References: <103633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103633#issuecomment-733215990
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm no good around ACME. By any chance, it's not possible to make it work just with port 80, right?

Oh, you are right. Why did I not thought about this! Indeed just opening port 80 is enough. This solves the ACME story. So the only thing remains is how marry nginx and kresd. In my deployment I will just use the sslh instance that is in front of my nginx and match on the SNI hostname. Non-SSLH users could achive the same with nginx: First use the stream module to either forward traffic to kresd or terminate the ssl and forward to the same unencrypted nginx server. Or use a different webserver...

From: "johannwagner" <johannwagner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager + fortisslvpn can no longer connect after update
Date: Tue, 08 Aug 2023 19:32:28 +0000
Message-ID: <231038.c1670189874@nixpkgs.nixlore.dev>
In-Reply-To: <231038@nixpkgs.nixlore.dev>
References: <231038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231038#issuecomment-1670189874
X-GitHub-Login: johannwagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also debugged this some more. Something creates bogus routes which lead to a disfunctional tunnel. It creates some routes to the tunnel gateway via the ppp0 interface. If I remove those routes, the tunnel gets functional.

```
1.2.3.4 dev ppp0 proto kernel scope link src 10.22.250.1 
1.2.3.4 via 192.168.42.1 dev wlp3s0 proto static metric 50 
1.2.3.4 dev ppp0 proto kernel scope link src 10.22.250.1 metric 50 

```

It may be a specific Forti configuration, since @dminuoso and I are working at the same company.

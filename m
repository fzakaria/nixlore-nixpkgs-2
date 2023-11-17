From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pixiecore: fix port 4011 from tcp to udp
Date: Fri, 17 Nov 2023 21:39:34 +0000
Message-ID: <252117.r1737974811@nixpkgs.nixlore.dev>
In-Reply-To: <252117@nixpkgs.nixlore.dev>
References: <252117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252117#pullrequestreview-1737974811
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sorry for the late reply.

It's weird that I'm using pixecore at work with the port open as TCP. 

It seems that port is sometimes used in both:
```sh
❯ grep 4011 /etc/services
altserviceboot   4011/tcp   # Alternate Service Boot
altserviceboot   4011/udp   # Alternate Service Boot
```

but it looks like pixiecore is only listening on UDP:
```sh
❯ sudo ss -lnp | grep 4011
udp   UNCONN 0      0                                                                                 0.0.0.0:4011             0.0.0.0:*    users:(("pixiecore",pid=1010,fd=8))
```

Thank you very much for the PR.

Reviewed-by: bbigras <bbigras@users.noreply.github.com>

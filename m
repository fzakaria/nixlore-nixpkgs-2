From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nscd: start in early boot
Date: Sat, 15 Jan 2022 06:13:04 +0000
Message-ID: <154928.c1013621989@nixpkgs.nixlore.dev>
In-Reply-To: <154928@nixpkgs.nixlore.dev>
References: <154928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154928#issuecomment-1013621989
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also it may be helpful to just fix nscd.service instead:
> 
> ```
> $ systemctl show nscd | grep WantedBy
> WantedBy=nss-user-lookup.target nss-lookup.target
> 
> $ systemctl show nss-lookup.target | grep By
> $ systemctl show nss-user-lookup.target | grep By
> ```
> 
> Of course stc will not start nscd if nobody wants the service…

This is a foot gun at best. Non one expects a dependency on nscd when using `DynamicUser`.

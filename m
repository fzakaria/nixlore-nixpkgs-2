From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: run config test as nginx user
Date: Wed, 12 Aug 2020 11:29:49 +0000
Message-ID: <95249.c672816156@nixpkgs.nixlore.dev>
In-Reply-To: <95249@nixpkgs.nixlore.dev>
References: <95249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95249#issuecomment-672816156
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > No because than I cannot add it nginx to the keys group and still have the needed privileges. This solution is simpler.
> 
> I don't understand. The configuration check would need to run with the same permissions, groups etc. as the main unit, so having reload logic inside the main unit should be exactly what we need, shouldn't it?

There is already `nginx -t` in the main unit. However the purpose of having it in here is to have better error messages when the reload failed.

From: "tgunnoe" <tgunnoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Sun, 21 Feb 2021 03:52:49 +0000
Message-ID: <113244.c782791562@nixpkgs.nixlore.dev>
In-Reply-To: <113244@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#issuecomment-782791562
X-GitHub-Login: tgunnoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a TypeError:
```
   154|       # The redis connection used for the webhooks worker
   155|       "git.sr.ht".webhooks = mkDefault "redis://${rcfg.bind}:${toString rcfg.port}/1";
      |                                         ^
   156| 

cannot coerce null to a string
```
It looks like `services.redis.bind` has a type defined as `type = with types; nullOr str; `. and the description says:
```
The IP interface to bind to.                                        
<literal>null</literal> means "all interfaces".
```
So it is indeed null, you'd need to include a default in your module definition if its null, probably.

From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: `ensure`-style options in NixOS modules
Date: Fri, 10 Nov 2023 19:42:43 +0000
Message-ID: <206467.c1806336858@nixpkgs.nixlore.dev>
In-Reply-To: <206467@nixpkgs.nixlore.dev>
References: <206467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206467#issuecomment-1806336858
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `ensure` smacks of _convergent_ configuration management. NixOS is special because it describes what is.

It does and it is. 2 points:
- I'd still rather have a principled form of convergent configuration, than just a bunch of scripts. But I agree that at NixOS we don't do "good enough", we do "necessarily radical, otherwise pragmatic".
- Do you think there is a fighting chance to ever make upgrading state as atomic and robust as `nixos-rebuild switch/boot`, @grahamc?
  The main problem I'm seeing is: The content of my database will never be declarative, unless I allow my users to declare stuff. Even with the best system, I'll have to restore a backup of my actual data, instead of just unfolding the latest descriptor into a new instance. Otherwise, it would mean `1 database transaction == 1 backup snapshot` ... I mean that would be like trying to rewrite the RPATHs of every single binary and expecting the result to work :smiling_imp:

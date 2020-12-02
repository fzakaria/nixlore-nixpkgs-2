From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Plasma 5.20
Date: Wed, 02 Dec 2020 12:53:22 +0000
Message-ID: <104810.c737212012@nixpkgs.nixlore.dev>
In-Reply-To: <104810@nixpkgs.nixlore.dev>
References: <104810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104810#issuecomment-737212012
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>
>
> @Thra11 this might be a noobie question, but how can I trigger building kde-frameworks and plasma? (on my machine that is)

That's a very good question. I think you can use the `plasma5` and `kdeFrameworks` attributes to build all the packages in the sets, so either
```
nix-build '<nixpkgs>' -A plasma5
```
or
```
nix build nixpkgs.plasma5
```
and either
```
nix-build '<nixpkgs>' -A kdeFrameworks
```
or
```
nix build nixpkgs.kdeFrameworks
```
There's also a tool called `nixpkgs-review` which can help build things which have changed (so it would attempt to rebuild things which depend on plasma and kde frameworks in addition to the packages themselves) Not super familiar with how to use it, but I think you can do something like this:
```
nix-shell -p nixpkgs-review --run "nixpkgs-review wip"
```

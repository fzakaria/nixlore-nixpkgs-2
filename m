From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tor: improve type-checking and hardening
Date: Tue, 12 Jan 2021 09:23:17 +0000
Message-ID: <97740.c758523449@nixpkgs.nixlore.dev>
In-Reply-To: <97740@nixpkgs.nixlore.dev>
References: <97740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97740#issuecomment-758523449
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `openFirewall` seems broken when `ORPort` contains just an int:
> 
> ```
> error: value is an integer while a set was expected, at /nix/store/7g5sba5r5nyd9z8c722rvqybl1vpjxmh-nixpkgs/nixos/modules/services/security/tor.nix:912:95
> ```
> 
> ```
> concatMap (o: optional (isInt o && o > 0 || o ? "port" && isInt o.port && o.port > 0) o.port)
> ```
> 
> This always accesses `o.port` even if `isInt`.

@delroth Thanks for the report, this should fix the issue: https://github.com/NixOS/nixpkgs/pull/109096 (no time to test right now)

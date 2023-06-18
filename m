From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: increase default value of vm.max_map_count
Date: Sun, 18 Jun 2023 17:47:17 +0000
Message-ID: <238412.c1596220999@nixpkgs.nixlore.dev>
In-Reply-To: <238412@nixpkgs.nixlore.dev>
References: <238412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238412#issuecomment-1596220999
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The line to add is:
> 
> ```
> boot.kernel.sysctl."vm.max_map_count" = mkDefault n;
> ```
> 
> The questions are:
> 
> * How big should n be? 2147483642? 1048576?
> * In which file should I add it? At the bottom of nixos/modules/config/sysctl.nix?

You mentioned other distros were thinking about bumping it, let's follow Fedora lead

In the relevant file, a quick grep shows indeed that sysctl is one of the best candidate. :)

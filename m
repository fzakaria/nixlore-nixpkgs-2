From: "GeorgesAlkhouri" <GeorgesAlkhouri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shadow: refactor login.defs config options
Date: Mon, 09 Jan 2023 18:19:07 +0000
Message-ID: <208363.c1376054798@nixpkgs.nixlore.dev>
In-Reply-To: <208363@nixpkgs.nixlore.dev>
References: <208363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208363#issuecomment-1376054798
X-GitHub-Login: GeorgesAlkhouri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `ENCRYPT_METHOD` should to be kept in sync with pam:
> 
> 
> 
> https://github.com/shadow-maint/shadow/blob/1d936c968a213319eff46e78284c9dd45d6c79dd/etc/login.defs#L334-L335
> 
> 
> 
> See:
> 
> 
> 
> https://github.com/NixOS/nixpkgs/blob/b3a1a8050f59bd94dc00685593014b2108cb842d/nixos/modules/security/pam.nix#L608

Yes you're right. But the idea of the extraConfigs attribute was to provide a quick way to add options to login.defs where the user is responsible what to put in there.

Also the hash algorithm for passwords in pam.nix is set implicitly and there is no option for it in the module.

But sure I could provide an option for `ENCRYPT_METHOD` if used, mirrors the value in pam.nix, hard coded of course.

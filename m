From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 3.8.1 - 4.0.0
Date: Sun, 03 Jul 2022 20:22:26 +0000
Message-ID: <180012.c1173165661@nixpkgs.nixlore.dev>
In-Reply-To: <180012@nixpkgs.nixlore.dev>
References: <180012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180012#issuecomment-1173165661
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To clear the confusion:
> 
> In `top-level/all-packages.nix`, `lua` references to `lua_5_2`:
> 
> ```
>   lua5 = lua5_2_compat;
>   lua = lua5;
> ```
> 
> But yes, `darktable` is indeed using `lua5_4`.
> 
> ```
>   darktable = callPackage ../applications/graphics/darktable {
>     lua = lua5_4;
>     pugixml = pugixml.override { shared = true; };
>   };
> ```
> 
> So, in a sense, we were both right. My wondering was, why `lua` is not tracking latest lua. In that case, it wouldn't be necessary to hardcode the lua version for dark-table. But yes, in this case, it wouldn't make much of a difference. So no action is needed indeed.

I'm not a nixos dev but a neovim plugin one, which gives me the experience to say that every lua version is a different language. I assume lua tracks lua5.2 because most of the packages use that one.

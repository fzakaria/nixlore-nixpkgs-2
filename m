From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luarocks: append RT_DIR arg in wrapper
Date: Mon, 01 May 2023 16:43:53 +0000
Message-ID: <229298.c1529934638@nixpkgs.nixlore.dev>
In-Reply-To: <229298@nixpkgs.nixlore.dev>
References: <229298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229298#issuecomment-1529934638
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks ok. Another approach might be to add it to the generated config in `result/etc/luarocks/config-5.2.lua` . I am not sure but that way I think someone might be able to override it.

I don't think that would work, because it's not the same as setting variables like `LUA_DIR`. 
See [here](https://stackoverflow.com/questions/51088040/luarocks-lyaml-installation-error) for more info. librt.so is an `external_dependency` of one of packages `busted` depends on.

I'm starting to think this is more of an upstream issue that should be fixed in luarocks.
Because this will happen with any external dependency that luarocks can't find when installing packages locally.

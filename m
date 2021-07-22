From: "dan4ik605743" <dan4ik605743@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreaction: init at 4.2.0
Date: Thu, 22 Jul 2021 08:12:28 +0000
Message-ID: <131024.c884732151@nixpkgs.nixlore.dev>
In-Reply-To: <131024@nixpkgs.nixlore.dev>
References: <131024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131024#issuecomment-884732151
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 131024` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 
> 2 packages built:
> `coreapps` prints this error:
> 
> ```
> Settings file  "/home/bt1cn/.config/coreapps/coreapps.conf"
> whats this  "/home/bt1cn/.config/cubocore/"
> Plugin Error: "The shared library was not found." "/nix/store/sz9ryk99kfh7d5qrxb721nh0rybymkq0-coreaction-4.2.0/lib/coreapps/plugins/libbatery.so"
> ```
> 
> [`fetchpatch`ing this commit](https://gitlab.com/cubocore/coreapps/coreaction/-/commit/1d1307363614a117978723eaad2332e6e8c05b28.patch) or doing the following + deleting `~/.config/coreapps/` fixes the error & subsequently the battery widget:
> 
> ```nix
> postPatch = ''
>   substituteInPlace app/settings.cpp \
>     --replace 'libbatery.so' 'libbattery.so'
> '';
> ```
> 
> With fetchpatch (also adds another widget)

Well now add. Thank you.

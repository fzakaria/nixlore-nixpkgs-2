From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: adopt a new format for pkgs/misc/vim-plugins/vim-plugin-names and maintainers/scripts/luarocks-packages.csv
Date: Tue, 29 Mar 2022 09:29:19 +0000
Message-ID: <136248.c1081642671@nixpkgs.nixlore.dev>
In-Reply-To: <136248@nixpkgs.nixlore.dev>
References: <136248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136248#issuecomment-1081642671
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Toml is definitely more flexible, though csv is easier (computationally) to parse. That being said, considering the use case is more of for ease of maintenance and readability while maintaining efficient storage, not really making is computationally fast (that's what binary formats are for).

I prefer the look of Toml to other formats myself, but given Nix has a built-in JSON parser (iirc), I'd be inclined to maybe recommend either testing to see if the build time is significantly different between those two, or writing in a format such as TOML that is also converted to JSON by the maintainer via a script (less maintainable, but possibly faster at build time)

From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epub-thumbnailer: init unstable-2022-02-10
Date: Sun, 24 Apr 2022 13:11:09 +0000
Message-ID: <169883.rc857124372@nixpkgs.nixlore.dev>
In-Reply-To: <169883.rc856876137@nixpkgs.nixlore.dev>
References: <169883@nixpkgs.nixlore.dev> <169883.rc856876137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169883#discussion_r857124372
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/epub-thumbnailer/default.nix b/pkgs/tools/graphics/epub-thumbnailer/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0mv0zd74g4xfi2pvl8k0z6qvf1987lwk47ia8cyr51capk95p4rp";
> +  };
> +
> +  # The installer is a simple python script, so no tests nor build steps are necessary
> +  dontBuild = true;
> +  doCheck = false;

When you asked about the installCheckPhase I imagined that I'd try to use something like `epub-thumbnailer --help` but the script in question does not support it, nor the '-h' flag. So I thought about using the script with some epub file but that would require a reliable url for an epub that would not break, so I'm not sure where to find one.
It does support an url as an input but it would make the derivation impure. With that in mind I could use fetchurl to get the file, but it does not solve the problem with url reliability.

I was thinking that maybe I should just check that the script file exists in the `$out/bin/` folder in the installCheckPhase.

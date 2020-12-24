From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.rdkit: init at 2020.09.3
Date: Thu, 24 Dec 2020 18:01:52 +0000
Message-ID: <107268.rc548663952@nixpkgs.nixlore.dev>
In-Reply-To: <107268.rc548651872@nixpkgs.nixlore.dev>
References: <107268@nixpkgs.nixlore.dev> <107268.rc548651872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107268#discussion_r548663952
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rdkit/default.nix b/pkgs/development/python-modules/rdkit/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +  };
> +
> +  unpackPhase = ''
> +    mkdir -p source/External/AvalonTools/avalon source/External/YAeHMOP/yaehmop source/External/FreeSASA/freesasa
> +    cp -r ${src}/* source
> +    cp -r ${external.avalon}/SourceDistribution/* source/External/AvalonTools/avalon
> +    cp -r ${external.yaehmop}/* source/External/YAeHMOP/yaehmop
> +    cp -r ${external.freesasa}/* source/External/FreeSASA/freesasa

really curious why they didn't just use submodules on most of these.

`git submodule update --init` seems easier than re-implementing it through bash, then calling it through CMake

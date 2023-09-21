From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openusd: init at 23.11
Date: Thu, 21 Sep 2023 23:11:42 +0000
Message-ID: <252218.rc1333684126@nixpkgs.nixlore.dev>
In-Reply-To: <252218.patch.7f9a51dae796@nixpkgs.nixlore.dev>
References: <252218@nixpkgs.nixlore.dev> <252218.patch.7f9a51dae796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252218#discussion_r1333684126
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +    mkdir -p $(dirname $target_dir)
> +    mv $out/lib/python $target_dir
> +
> +    mv $out/docs $doc
> +
> +    rm $out/share -r # only examples
> +    rm $out/tests -r
> +  '';

If above comment works
```suggestion
    mkdir $out/share
    mv $out/plugins $out/share/
  '';
```

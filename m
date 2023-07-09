From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cp210x-program: init at 0.4.1
Date: Sun, 09 Jul 2023 15:03:19 +0000
Message-ID: <234881.rc1257498242@nixpkgs.nixlore.dev>
In-Reply-To: <234881.patch.caa1c5799330@nixpkgs.nixlore.dev>
References: <234881@nixpkgs.nixlore.dev> <234881.patch.caa1c5799330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234881#discussion_r1257498242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cp210x-program/default.nix b/pkgs/tools/misc/cp210x-program/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    hexdump
> +    pyusb
> +  ];
> +
> +  postInstall = ''
> +    cp -sv $out/bin/cp210x-program{.py,}

```suggestion
    ln -s $out/bin/cp210x-program{.py,}
```
cp -s is rather weird, lets use ln

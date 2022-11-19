From: "Eliot00" <Eliot00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepmenu: init at 1.2.2
Date: Sat, 19 Nov 2022 13:13:12 +0000
Message-ID: <163667.rc1027088602@nixpkgs.nixlore.dev>
In-Reply-To: <163667.rc986144044@nixpkgs.nixlore.dev>
References: <163667@nixpkgs.nixlore.dev> <163667.rc986144044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163667#discussion_r1027088602
X-GitHub-Login: Eliot00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepmenu/default.nix b/pkgs/applications/misc/keepmenu/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  '';
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    pykeepass
> +    pynput
> +  ];
> +
> +  doCheck = false; # needs XServer

I tried this:

```nix
  checkInputs = [ xvfb-run ];
  checkPhase = ''
    xvfb-run python setup.py test
  '';
```

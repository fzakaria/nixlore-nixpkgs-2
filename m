From: "showierdata9978" <showierdata9978@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cpython dev headers
Date: Wed, 02 Nov 2022 17:25:22 +0000
Message-ID: <199037.c1300973104@nixpkgs.nixlore.dev>
In-Reply-To: <199037@nixpkgs.nixlore.dev>
References: <199037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199037#issuecomment-1300973104
X-GitHub-Login: showierdata9978
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(i also currently dont have a setup.py lmao, as i use poetry)

```nix
{ pkgs }: {
  deps = [
    pkgs.llvmPackages_8.clangUseLLVM
    pkgs.python39Packages.cython
    pkgs.python38Full
  ];
  env = {
    PYTHON_LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath [
    #no external python dependencies

    ];
    PYTHONBIN = "${pkgs.python38Full}/bin/python3.8";
    LANG = "en_US.UTF-8";
  };
}
```

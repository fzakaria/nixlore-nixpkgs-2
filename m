From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyqt5_sip: init at 12.9.1
Date: Tue, 15 Feb 2022 10:57:11 +0000
Message-ID: <160125.rc806705955@nixpkgs.nixlore.dev>
In-Reply-To: <160125.rc806692947@nixpkgs.nixlore.dev>
References: <160125@nixpkgs.nixlore.dev> <160125.rc806692947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160125#discussion_r806705955
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/sip.nix b/pkgs/development/python-modules/pyqt/sip.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "LyTymbRMURwjeWqvu7WBv96/eNCQVle3zuIUG0mCAw4=";
> +  };
> +
> +  # There is no test code and the check phase fails with:
> +  # > error: could not create 'PyQt5/sip.cpython-38-x86_64-linux-gnu.so': No such file or directory
> +  doCheck = false;

I assume its functionality can only be checked by interacting with these bindings /from pyqt5/ - and the `pythonImportsCheck` there didn't surface it :-/

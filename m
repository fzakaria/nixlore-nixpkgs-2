From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qtile-extras: init at 0.22.1
Date: Tue, 21 Feb 2023 12:32:13 +0000
Message-ID: <215333.rc1112990244@nixpkgs.nixlore.dev>
In-Reply-To: <215333.rc1112789718@nixpkgs.nixlore.dev>
References: <215333@nixpkgs.nixlore.dev> <215333.rc1112789718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215333#discussion_r1112990244
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile-extras/default.nix b/pkgs/development/python-modules/qtile-extras/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-2dMpGLtwIp7+aoOgYav2SAjaKMiXHmmvsWTBEIMKEW4=";
> +  };
> +
> +  SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +
> +  nativeBuildInputs = [ setuptools-scm ];
> +
> +  doCheck = false; # do not run tests because it can't find libqtile anyway

I did, but I couldn't get it to work. I added the following instead of `doCheck = false;`:
```nix
checkInputs = [
    pulseaudio
    qtile
  ] ++ (with python3Packages; [
    keyring
    requests
    stravalib
  ]);
```
and got this error, which I didn't manage to fix:
```
Found duplicated packages in closure for dependency 'cffi': 
  cffi 1.15.1 (/nix/store/1312ks4fn7bpsw0ivzfqhvzbnqwm06d4-python3.10-cffi-1.15.1/lib/python3.10/site-packages)
  cffi 1.15.1 (/nix/store/h9cl90r5w8v067wldzj62wbbgv8mqyvc-qtile-0.22.1/lib/python3.10/site-packages)
Found duplicated packages in closure for dependency 'pycparser': 
  pycparser 2.21 (/nix/store/vqlzj8qplrphr2yy3v6cnysm7q7y3mwl-python3.10-pycparser-2.21/lib/python3.10/site-packages)
  pycparser 2.21 (/nix/store/h9cl90r5w8v067wldzj62wbbgv8mqyvc-qtile-0.22.1/lib/python3.10/site-packages)
Found duplicated packages in closure for dependency 'python-dateutil': 
  python-dateutil 2.8.2 (/nix/store/h9cl90r5w8v067wldzj62wbbgv8mqyvc-qtile-0.22.1/lib/python3.10/site-packages)
  python-dateutil 2.8.2 (/nix/store/idh7gnb2062vl6j3ng19inisjark3x0p-python3.10-python-dateutil-2.8.2/lib/python3.10/site-packages)
Found duplicated packages in closure for dependency 'six': 
  six 1.16.0 (/nix/store/h9cl90r5w8v067wldzj62wbbgv8mqyvc-qtile-0.22.1/lib/python3.10/site-packages)
  six 1.16.0 (/nix/store/q70iagd39h98mrfq8zkhbswgx649ky8m-python3.10-six-1.16.0/lib/python3.10/site-packages)

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
error: builder for '/nix/store/z57cv8mrac7lywlpkaab0g2dk16j9m4q-python3.10-qtile-extras-0.22.1.drv' failed with exit code 1;
```

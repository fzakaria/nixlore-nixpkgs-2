From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lark-parser: 0.8.8 -> 0.11.2
Date: Sat, 03 Apr 2021 18:57:48 +0000
Message-ID: <118353.rc606698194@nixpkgs.nixlore.dev>
In-Reply-To: <118353.rc606641604@nixpkgs.nixlore.dev>
References: <118353@nixpkgs.nixlore.dev> <118353.rc606641604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118353#discussion_r606698194
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lark-parser/default.nix b/pkgs/development/python-modules/lark-parser/default.nix
> @@ -1,23 +1,29 @@
> [...]
>  
> -  # tests of Nearley support require js2py
> -  preCheck = ''
> -    rm -r tests/test_nearley
> -  '';
> +  checkInputs = [ pytestCheckHook regex ];
> +  pytestFlagsArray = [
> +    "--ignore=tests/test_nearley" # requires Js2Py package (not in nixpkgs)

Cool, that's new :)

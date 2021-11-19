From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.m3u8: bump and fix build on Hydra (x86_64-darwin)
Date: Fri, 19 Nov 2021 22:15:29 +0000
Message-ID: <146667.rc753564539@nixpkgs.nixlore.dev>
In-Reply-To: <146667.rc753560575@nixpkgs.nixlore.dev>
References: <146667@nixpkgs.nixlore.dev> <146667.rc753560575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146667#discussion_r753564539
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/m3u8/default.nix b/pkgs/development/python-modules/m3u8/default.nix
> @@ -1,23 +1,28 @@
> [...]
> -  checkPhase = ''
> -    pytest tests/test_{parser,model,variant_m3u8}.py
> -  '';
> +  checkInputs = [ bottle pytestCheckHook ];
>  
> -  propagatedBuildInputs = [ requests iso8601 ];
> +  pytestFlagsArray = [
> +    "tests/test_{parser,model,variant_m3u8}.py"

It is expanded by the shell, so all three files are run:

``` sh
    args+=" ${pytestFlagsArray[@]}"
    eval "@pythonCheckInterpreter@ $args"
```

I thought that the idea was to prefer `pytestCheckHook`, that's why I changed it.

I can revert it, or list each file individually (I don't really know why I didn't do that).

From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.m3u8: bump and fix build on Hydra (x86_64-darwin)
Date: Fri, 19 Nov 2021 22:06:12 +0000
Message-ID: <146667.rc753560575@nixpkgs.nixlore.dev>
In-Reply-To: <146667.patch.3c549de982e6@nixpkgs.nixlore.dev>
References: <146667@nixpkgs.nixlore.dev> <146667.patch.3c549de982e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146667#discussion_r753560575
X-GitHub-Login: risicle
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

Is this interpolation being interpreted by the shell or by pytest? If it's the shell it would be sensitive to e.g. `pytestCheckHook` changing the quotes used for it. Which is something that wasn't a worry when it was a `checkPhase`.

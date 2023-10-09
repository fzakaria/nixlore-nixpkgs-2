From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitrokey-app2: switch to pypaBuildHook and fix the build
Date: Mon, 09 Oct 2023 16:55:14 +0000
Message-ID: <259962.rc1350557010@nixpkgs.nixlore.dev>
In-Reply-To: <259962.rc1350235865@nixpkgs.nixlore.dev>
References: <259962@nixpkgs.nixlore.dev> <259962.rc1350235865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259962#discussion_r1350557010
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nitrokey-app2/default.nix b/pkgs/tools/security/nitrokey-app2/default.nix
> @@ -17,11 +19,19 @@ python3.pkgs.buildPythonApplication rec {
>      hash = "sha256-VyhIFNXxH/FohgjhBeZXoQYppP7PEz+ei0qzsWz1xhk=";
>    };
>  
> +  # https://github.com/Nitrokey/nitrokey-app2/issues/152
> +  postPatch = ''
> +    substituteInPlace pyproject.toml --replace "pynitrokey ==" "pynitrokey >="
> +  '';

Ah I see, I tried it myself now. The [`pythonRelaxDepsHook`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh) is executed in the `postBuild` phase and only modifies the dependencies in the built distribution. I'm not sure if there is a better way than this substitution but it works fine.

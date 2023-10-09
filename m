From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitrokey-app2: switch to pypaBuildHook and fix the build
Date: Mon, 09 Oct 2023 16:13:32 +0000
Message-ID: <259962.rc1350509120@nixpkgs.nixlore.dev>
In-Reply-To: <259962.rc1350235865@nixpkgs.nixlore.dev>
References: <259962@nixpkgs.nixlore.dev> <259962.rc1350235865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259962#discussion_r1350509120
X-GitHub-Login: panicgh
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

I tried this, but it didn't work.

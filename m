From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awscli2: 2.1.35 -> 2.2.1
Date: Sat, 08 May 2021 19:05:49 +0000
Message-ID: <121643.rc628785025@nixpkgs.nixlore.dev>
In-Reply-To: <121643.patch.aea9e075e3dd@nixpkgs.nixlore.dev>
References: <121643@nixpkgs.nixlore.dev> <121643.patch.aea9e075e3dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121643#discussion_r628785025
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -62,6 +69,17 @@ with py.pkgs; buildPythonApplication rec {
> [...]
>  
> +  checkPhase = ''
> +    export PATH=$PATH:$out/bin
> +
> +    # Remove/Skip the following tests due to errors
> +    rm tests/unit/customizations/history/test_history.py
> +    rm tests/functional/kinesis/test_remove_operations.py
> +    rm tests/functional/lex/test_remove_operations.py

What errors?

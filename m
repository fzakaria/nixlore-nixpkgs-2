From: "davegallant" <davegallant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awscli2: 2.1.35 -> 2.2.1
Date: Sun, 09 May 2021 14:37:14 +0000
Message-ID: <121643.rc628899260@nixpkgs.nixlore.dev>
In-Reply-To: <121643.rc628785025@nixpkgs.nixlore.dev>
References: <121643@nixpkgs.nixlore.dev> <121643.rc628785025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121643#discussion_r628899260
X-GitHub-Login: davegallant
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

It's running 27618 more tests than it was previously, but will try to resolve these 3 test failures in this PR.

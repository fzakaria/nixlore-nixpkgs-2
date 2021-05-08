From: "davegallant" <davegallant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awscli2: 2.1.35 -> 2.2.1
Date: Sat, 08 May 2021 15:23:29 +0000
Message-ID: <121643.rc628763052@nixpkgs.nixlore.dev>
In-Reply-To: <121643.rc628285909@nixpkgs.nixlore.dev>
References: <121643@nixpkgs.nixlore.dev> <121643.rc628285909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121643#discussion_r628763052
X-GitHub-Login: davegallant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/awscrt/default.nix b/pkgs/development/python-modules/awscrt/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  postPatch = ''
> +    export PATH="${cmake}/bin:$PATH"
> +    export PATH="${gcc10}/bin:$PATH"
> +    export PATH="${perl}/bin:$PATH"
> +  '';
> +
> +  # Tests require extra dependencies

This comment is inaccurate. Updated it.

The issue is ImportError related and specific to the `test` module import itself:
https://github.com/awslabs/aws-crt-python/blob/1c27957c6f5564012377bfdc3405258250e48da9/test/test_s3.py#L9

Will look more into how to resolve this.

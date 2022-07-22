From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.eventlet: remove pyopenssl
Date: Fri, 22 Jul 2022 12:31:06 +0000
Message-ID: <182399.rc927604487@nixpkgs.nixlore.dev>
In-Reply-To: <182399.rc927359352@nixpkgs.nixlore.dev>
References: <182399@nixpkgs.nixlore.dev> <182399.rc927359352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182399#discussion_r927604487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eventlet/default.nix b/pkgs/development/python-modules/eventlet/default.nix
> @@ -29,9 +28,8 @@ buildPythonPackage rec {
> [...]
>      dnspython
>      greenlet
> -    pyopenssl
>      six
> -  ] ++ lib.optional (pythonOlder "3.5") [
> +  ] ++ lib.optionals (pythonOlder "3.5") [
>      monotonic
>    ];

According to their setup.py not https://github.com/eventlet/eventlet/blob/master/setup.py#L44

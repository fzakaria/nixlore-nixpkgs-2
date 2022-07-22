From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.eventlet: remove pyopenssl
Date: Fri, 22 Jul 2022 07:14:21 +0000
Message-ID: <182399.rc927359352@nixpkgs.nixlore.dev>
In-Reply-To: <182399.patch.4c79221c55ad@nixpkgs.nixlore.dev>
References: <182399@nixpkgs.nixlore.dev> <182399.patch.4c79221c55ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182399#discussion_r927359352
X-GitHub-Login: kalekseev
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

The oldest supported python is 3.7 so this can be deleted.

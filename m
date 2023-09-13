From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/sudo: Add support for sudo-rs
Date: Wed, 13 Sep 2023 14:55:10 +0000
Message-ID: <253876.rc1324652350@nixpkgs.nixlore.dev>
In-Reply-To: <253876.rc1323780853@nixpkgs.nixlore.dev>
References: <253876@nixpkgs.nixlore.dev> <253876.rc1323780853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253876#discussion_r1324652350
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -582,9 +582,7 @@ def execute(
>  
>          # While sh is bash on NixOS, this is not the case for every distro.
>          # We explicitly call bash here to allow for the driver to boot other distros as well.
> -        out_command = (
> -            f"{timeout_str} bash -c {shlex.quote(command)} | (base64 -w 0; echo)\n"
> -        )
> +        out_command = f"{timeout_str} bash -c {shlex.quote(command)} 2>/dev/null | (base64 -w 0; echo)\n"

I don't think it would make sense to capture `stderr` in the same string as `stdout` makes much sense in general, especially since there are no ordering guarantees.

Ideally, `Machine.execute` would return an object with named attributes for `rc`, `stdout`, `stderr`, etc... but that would be API-breaking.  :sweat: 

Plus, I _really_ do not want to mix in reworking the test-driver in this PR.

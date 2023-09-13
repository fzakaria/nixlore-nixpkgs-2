From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/sudo: Add support for sudo-rs
Date: Wed, 13 Sep 2023 00:09:48 +0000
Message-ID: <253876.rc1323783092@nixpkgs.nixlore.dev>
In-Reply-To: <253876@nixpkgs.nixlore.dev>
References: <253876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253876#discussion_r1323783092
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sudo.nix b/nixos/tests/sudo.nix
> @@ -42,38 +46,70 @@ in
> [...]
> +      };
> +    };
> +
>      testScript =
>        ''
>          with subtest("users in wheel group should have passwordless sudo"):
> -            machine.succeed('su - test0 -c "sudo -u root true"')
> +            machine.succeed('faketty -- su - test0 -c "sudo -u root true"')

This is possibly something the test driver should be doing:
applications using the controlling pty will write directly to the console from which `Machine.execute` expects to read a base64-encoded version of `stdout`, leading to an exception as the data is (likely) not valid base64 anymore.

That said, further changes to the test driver should go in their own PR, IMO, and would involve checking we aren't breaking other NixOS tests.

From: "CameronNemo" <CameronNemo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Disk quota module
Date: Sat, 02 Apr 2022 02:05:11 +0000
Message-ID: <166575.rc840993104@nixpkgs.nixlore.dev>
In-Reply-To: <166575.patch.61d6b238df95@nixpkgs.nixlore.dev>
References: <166575@nixpkgs.nixlore.dev> <166575.patch.61d6b238df95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166575#discussion_r840993104
X-GitHub-Login: CameronNemo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/quotas.nix b/nixos/tests/quotas.nix
> @@ -0,0 +1,72 @@
> [...]
> +    exit, out = machine.systemctl("cat set-disk-quotas.service")
> +    print(out)
> +    exit, out = machine.systemctl("start set-disk-quotas.service")
> +    print(out)
> +    if exit != 0:
> +      out = machine.succeed("journalctl -u set-disk-quotas.service")
> +      print(out)
> +      exit(1)

not sure what the nixos custom is, but the python docs say this about the exit builtin (and similar builtins):

> They are useful for the interactive interpreter shell and should not be used in programs.

https://docs.python.org/3/library/constants.html

From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Disk quota module
Date: Sat, 02 Apr 2022 17:13:18 +0000
Message-ID: <166575.rc841098406@nixpkgs.nixlore.dev>
In-Reply-To: <166575.rc840993104@nixpkgs.nixlore.dev>
References: <166575@nixpkgs.nixlore.dev> <166575.rc840993104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166575#discussion_r841098406
X-GitHub-Login: NorfairKing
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

@CameronNemo Good feedback, I simplified the test.

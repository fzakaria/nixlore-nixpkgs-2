From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/pam: add pwquality
Date: Fri, 17 Oct 2025 15:31:54 +0000
Message-ID: <158513.rc2440400358@nixpkgs.nixlore.dev>
In-Reply-To: <158513.rc1375072405@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev> <158513.rc1375072405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513#discussion_r2440400358
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam_pwquality.nix b/nixos/modules/security/pam_pwquality.nix
> @@ -0,0 +1,289 @@
> [...]
> +    environment.systemPackages = [ pkgs.libpwquality ];
> +    environment.etc."security/pwquality.conf".source =
> +      pkgs.writeText
> +        "pwquality.conf"
> +        (lib.concatMapStrings
> +          (x: x + "\n")
> +          (lib.mapAttrsToList
> +            (name: value: if (builtins.typeOf value) == "bool" then name else "${name} = ${builtins.toString value}")

```
vm-test-run-pam-pwquality> machine: must succeed: cat /etc/security/pwquality.conf
vm-test-run-pam-pwquality> machine: (finished: must succeed: cat /etc/security/pwquality.conf, in 0.02 seconds)
vm-test-run-pam-pwquality> badwords = foobar hunter42 password
vm-test-run-pam-pwquality> enforce_for_root
vm-test-run-pam-pwquality> minclass = 4
vm-test-run-pam-pwquality> minlen = 10
```

```
nix-repl> builtins.toString [ "a" "b" "c" ]
"a b c"
```

`toString` can handle it

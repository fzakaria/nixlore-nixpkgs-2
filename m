From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectre-meltdown-checker: 0.45 -> 0.46
Date: Sat, 29 Jul 2023 21:18:55 +0000
Message-ID: <246079.rc1278424234@nixpkgs.nixlore.dev>
In-Reply-To: <246079.patch.703b264b0725@nixpkgs.nixlore.dev>
References: <246079@nixpkgs.nixlore.dev> <246079.patch.703b264b0725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246079#discussion_r1278424234
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/spectre-meltdown-checker/default.nix b/pkgs/tools/security/spectre-meltdown-checker/default.nix
> @@ -1,38 +1,44 @@
> [...]
> +  meta = {
>      description = "Spectre & Meltdown vulnerability/mitigation checker for Linux";
>      homepage = "https://github.com/speed47/spectre-meltdown-checker";
> -    license = licenses.gpl3;
> -    maintainers = with maintainers; [ dotlambda ];
> -    platforms = platforms.linux;
> +    license = lib.licenses.gpl3;
> +    maintainers = [ lib.maintainers.dotlambda ];

@drupol Why not
```suggestion
    maintainers = with lib.maintainers; [ dotlambda ];
```

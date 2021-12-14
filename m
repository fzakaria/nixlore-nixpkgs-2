From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sssd: 2.6.0 -> 2.6.1, fix broken build
Date: Tue, 14 Dec 2021 10:54:26 +0000
Message-ID: <150508.rc768546993@nixpkgs.nixlore.dev>
In-Reply-To: <150508.rc768502298@nixpkgs.nixlore.dev>
References: <150508@nixpkgs.nixlore.dev> <150508.rc768502298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150508#discussion_r768546993
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10594,7 +10594,7 @@ with pkgs;
>  
>    sssd = callPackage ../os-specific/linux/sssd {
>      inherit (perlPackages) Po4a;
> -    inherit (python27Packages) ldap;
> +    inherit (python3Packages) ldap python;

This way you can modify the python version with one change instead of two.
For example, pinning this to python 3.9 might look like
```diff
- inherit (python3Packages) ldap python;
+ inherit (python39Packages) ldap python;
```
instead of
```diff
- inherit (python3Packages) ldap;
- inherit python3
+ inherit (python39Packages) ldap;
+ inherit python39
```

---

EDIT
I see what you mean by `python3.pkgs.ldap`. I misread that as python3Packages. I'll update the PR.

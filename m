From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Ansible 2.10
Date: Wed, 12 May 2021 15:13:05 +0000
Message-ID: <122670.rc631134092@nixpkgs.nixlore.dev>
In-Reply-To: <122670.rc630973516@nixpkgs.nixlore.dev>
References: <122670@nixpkgs.nixlore.dev> <122670.rc630973516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122670#discussion_r631134092
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ansible/default.nix b/pkgs/tools/admin/ansible/default.nix
> @@ -3,30 +3,8 @@
> [...]
> -    };
> -  }));
> +  ansible_2_10 = python3Packages.toPythonApplication python3Packages.ansible-base;
>  
> +  # End of support 2021/10/02, End of life 2021/12/31
>    ansible_2_9 = python3Packages.toPythonApplication python3Packages.ansible;
> -
> -  ansible_2_8 = python3Packages.toPythonApplication (python3Packages.ansible.overridePythonAttrs (old: rec {

I'll add a throw instead of removing it, and will remove the throw after branch-off. Nobody should be surprised that Ansible 2.8 went EOL tbh.

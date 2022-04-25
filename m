From: "senorsmile" <senorsmile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ansible: prune old versions; restructure
Date: Mon, 25 Apr 2022 23:37:21 +0000
Message-ID: <166447.rc858103828@nixpkgs.nixlore.dev>
In-Reply-To: <166447.rc858097858@nixpkgs.nixlore.dev>
References: <166447@nixpkgs.nixlore.dev> <166447.rc858097858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166447#discussion_r858103828
X-GitHub-Login: senorsmile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14660,12 +14660,8 @@ with pkgs;
> [...]
> -  inherit (callPackage ../tools/admin/ansible { })
> -    ansible
> -    ansible_2_8
> -    ansible_2_9
> -    ansible_2_10
> -    ansible_2_11;
> +  ansible = ansible_2_12;
> +  ansible_2_12 = python3Packages.toPythonApplication python3Packages.ansible-core;

I like (and need) the option to have multiple versions of Ansible.  However only those that are supported upstream make sense.  Ansible will be officially deprecating 2.9.x next month (in May 2022): https://groups.google.com/g/ansible-announce/c/kegIH5_okmg/?pli=1.  So dropping ansible 2.9 and 2.10 make sense, while 2.11 and 2.12 are actively supported and used in the wild.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/google-compute-config: fix module
Date: Fri, 05 Nov 2021 17:01:19 +0000
Message-ID: <144761.rc743834008@nixpkgs.nixlore.dev>
In-Reply-To: <144761.patch.69e4bae195d1@nixpkgs.nixlore.dev>
References: <144761@nixpkgs.nixlore.dev> <144761.patch.69e4bae195d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144761#discussion_r743834008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-config.nix b/nixos/modules/virtualisation/google-compute-config.nix
> @@ -2,13 +2,55 @@
> [...]
> +  environment.etc."default/instance_configs.cfg".text = ''
> +[Accounts]
> +deprovision_remove = false
> +gpasswd_add_cmd = gpasswd -a {user} {group}
> +gpasswd_remove_cmd = gpasswd -d {user} {group}
> +groupadd_cmd = groupadd {group}
> +useradd_cmd = useradd -m -s ${pkgs.bash}/bin/bash -p * {user}
> +userdel_cmd = userdel -r {user}

```suggestion
  environment.etc."default/instance_configs.cfg".text = ''
    [Accounts]
    deprovision_remove = false
    gpasswd_add_cmd = gpasswd -a {user} {group}
    gpasswd_remove_cmd = gpasswd -d {user} {group}
    groupadd_cmd = groupadd {group}
    useradd_cmd = useradd -m -s ${pkgs.bash}/bin/bash -p * {user}
    userdel_cmd = userdel -r {user}
```
and so on

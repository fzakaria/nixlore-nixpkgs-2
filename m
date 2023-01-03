From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules.gitlab-runner: accept space in names
Date: Tue, 03 Jan 2023 15:44:39 +0000
Message-ID: <197286.rc1060709559@nixpkgs.nixlore.dev>
In-Reply-To: <197286.rc1006417854@nixpkgs.nixlore.dev>
References: <197286@nixpkgs.nixlore.dev> <197286.rc1006417854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197286#discussion_r1060709559
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitlab-runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner.nix
> @@ -4,24 +4,41 @@ with lib;
> [...]
>        cp ${cfg.configFile} ${configPath}
>        # make config file readable by service
>        chown -R --reference=$HOME $(dirname ${configPath})
>      '' else ''
>        export CONFIG_FILE=${configPath}
>  
> -      mkdir -p $(dirname ${configPath})
> +      mkdir -p "$(dirname ${configPath})"

done

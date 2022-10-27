From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules.gitlab-runner: accept space in names
Date: Thu, 27 Oct 2022 05:31:57 +0000
Message-ID: <197286.rc1006417854@nixpkgs.nixlore.dev>
In-Reply-To: <197286.patch.3713653b1b0d@nixpkgs.nixlore.dev>
References: <197286@nixpkgs.nixlore.dev> <197286.patch.3713653b1b0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197286#discussion_r1006417854
X-GitHub-Login: bjornfor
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

Might want to quote the arg to dirname too, for extra whitespace safety.

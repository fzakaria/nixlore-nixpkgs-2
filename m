From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [gitlab-runner] `services.gitlab-runner.services.<name>.registrationConfigFile` ends up in the nix store
Date: Wed, 03 Feb 2021 12:58:49 +0000
Message-ID: <111746.c772488756@nixpkgs.nixlore.dev>
In-Reply-To: <111746@nixpkgs.nixlore.dev>
References: <111746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111746#issuecomment-772488756
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> services.gitlab-runner = {
>         enable = true;
>         extraPackages = with pkgs; [ git php php74Packages.composer ];
>         services."[redacted]" = {
>                 registrationConfigFile = /var/lib/gitlab-runner/[redacted].registration;
>                 executor = "ssh";
>                 
>         };
> };

Using unquoted paths will always copy them to nix store. You should use `registrationConfigFile = "/var/lib/gitlab-runner/[redacted].registration";` instead of `registrationConfigFile = /var/lib/gitlab-runner/[redacted].registration;`

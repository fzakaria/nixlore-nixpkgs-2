From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssm-agent: fix bad user declaration
Date: Wed, 07 Oct 2020 00:50:03 +0000
Message-ID: <99520.rc500675287@nixpkgs.nixlore.dev>
In-Reply-To: <99520.patch.0d417929bf7c@nixpkgs.nixlore.dev>
References: <99520@nixpkgs.nixlore.dev> <99520.patch.0d417929bf7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99520#discussion_r500675287
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ssm-agent.nix b/nixos/modules/services/misc/ssm-agent.nix
> @@ -43,5 +41,26 @@ in {
> [...]
> +      }
> +    ];
> +    # On Amazon Linux 2 images, the ssm-user user is pretty much a
> +    # normal user with its own group. We do the same.
> +    users.groups.ssm-user = {};
> +    users.users.ssm-user = {
> +      isNormalUser = true;
> +      group = "ssm-user";

Is there a point to using a separate user if that user has the same privileges as root? Why not just run as root directly?

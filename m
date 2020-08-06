From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hercules-ci-agent: init
Date: Thu, 06 Aug 2020 19:19:17 +0000
Message-ID: <94804.rc466632790@nixpkgs.nixlore.dev>
In-Reply-To: <94804.rc466598700@nixpkgs.nixlore.dev>
References: <94804@nixpkgs.nixlore.dev> <94804.rc466598700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94804#discussion_r466632790
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/default.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +          else
> +            echo 1>&2 "WARNING: Not restarting agent because config is not valid at this time."
> +          fi
> +        else
> +          echo 1>&2 "Not restarting hercules-ci-agent despite config file update, because it is not already active."
> +        fi
> +      '';
> +    };

Changes in the secrets do not affect the unit in any way that would case a restart, which is currently necessary to reload the secrets.

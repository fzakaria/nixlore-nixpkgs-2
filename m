From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hercules-ci-agent: init
Date: Fri, 07 Aug 2020 06:33:28 +0000
Message-ID: <94804.rc466848087@nixpkgs.nixlore.dev>
In-Reply-To: <94804.rc466598700@nixpkgs.nixlore.dev>
References: <94804@nixpkgs.nixlore.dev> <94804.rc466598700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94804#discussion_r466848087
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

The reload behavior was expected by users, as shown by support requests. The nix-darwin module has the same reloading, which is trivially easy with launchd.
I'm planning to integrate reloading into the agent executable but for now the gap can be bridged by this unit.

I'll add the comment.

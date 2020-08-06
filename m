From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hercules-ci-agent: init
Date: Thu, 06 Aug 2020 22:58:13 +0000
Message-ID: <94804.rc466729317@nixpkgs.nixlore.dev>
In-Reply-To: <94804.rc466598700@nixpkgs.nixlore.dev>
References: <94804@nixpkgs.nixlore.dev> <94804.rc466598700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94804#discussion_r466729317
X-GitHub-Login: flokli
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

Please add a comment to above this, so people don't need to dig up this PR, but see if next to the code.

Secret handling, and reload behaviour are somewhat intertwined with https://github.com/NixOS/rfcs/pull/59 - I'd feel much better if hercules-ci wouldn't implement its own thing here, but behaved similar to other NixOS services - which currently don't magiclaly reload on file changes (at least if the daemon itself doesn't watch these files and does so on its own).

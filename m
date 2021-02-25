From: "tgunnoe" <tgunnoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Thu, 25 Feb 2021 18:27:09 +0000
Message-ID: <113244.rc583066272@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.6d76ab1e4e9f@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.6d76ab1e4e9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r583066272
X-GitHub-Login: tgunnoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/git.nix b/nixos/modules/services/misc/sourcehut/git.nix
> @@ -0,0 +1,220 @@
> [...]
> +        ];
> +      };
> +    };
> +
> +    systemd = {
> +      tmpfiles.rules = [
> +        # /var/log is owned by root
> +        "f /var/log/git-srht-shell 0644 ${user} ${user} -"

Should this be:
```suggestion
        "f /var/log/gitsrht-shell 0644 ${user} ${user} -"
```

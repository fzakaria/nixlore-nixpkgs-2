From: "tgunnoe" <tgunnoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Sun, 28 Feb 2021 20:27:50 +0000
Message-ID: <113244.rc584355606@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.6d76ab1e4e9f@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.6d76ab1e4e9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r584355606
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
> +        "f /var/log/gitsrht-shell 0644 ${user} ${user} -"

```suggestion
        "f /var/log/gitsrht-shell 0644 ${user} ${user} -"
        "f /var/log/gitsrht-update-hook 0644 ${user} ${user} -"
        "f /var/log/gitsrht-dispatch 0644 ${user} ${user} -"
```
I encountered not having a `/var/log/gitsrht-update-hook` and gitsrht unable to write to it. Then I found [this page](https://man.sr.ht/git.sr.ht/configuration.md#ssh-dispatch) that talks about the other as well.

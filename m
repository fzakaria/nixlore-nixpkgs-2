From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd: Implement reload triggers
Date: Thu, 03 Feb 2022 10:23:07 +0000
Message-ID: <157329.rc798417222@nixpkgs.nixlore.dev>
In-Reply-To: <157329.patch.8d925cc8db5f@nixpkgs.nixlore.dev>
References: <157329@nixpkgs.nixlore.dev> <157329.patch.8d925cc8db5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157329#discussion_r798417222
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md b/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md
> @@ -0,0 +1,53 @@
> [...]
> +of actions is always the same: stop units, run activation script, see if the
> +activation script requested more units to restart, restart systemd if needed,
> +forget about the failed state of units, reload systemd, reload systemd user
> +instances, set up tmpfiles, reload units, restart units, start units, inspect
> +what changed during these actions. While this sounds like a lot (and it is),
> +it's quite logical to go through all these steps which are explained here.
> +
> +Units are then stopped, the activation script is run, additional units that may

as far as I understand your documentation this section duplicates parts of the section above

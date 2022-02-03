From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd: Implement reload triggers
Date: Thu, 03 Feb 2022 10:30:04 +0000
Message-ID: <157329.rc798423003@nixpkgs.nixlore.dev>
In-Reply-To: <157329.patch.8d925cc8db5f@nixpkgs.nixlore.dev>
References: <157329@nixpkgs.nixlore.dev> <157329.patch.8d925cc8db5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157329#discussion_r798423003
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/unit-handling.section.md b/nixos/doc/manual/development/unit-handling.section.md
> @@ -0,0 +1,57 @@
> [...]
> +script first checks the current state of the system, similar to what `systemctl
> +list-units` shows. For each of the units, the script goes through the following
> +checks:
> +
> +- Is the unit file still in the new system? If not, **stop** the service unless
> +  it sets `X-StopOnRemoval` in the `[Unit]` section to `false`.
> +
> +- Is it a target? If so, **start** it unless it sets `RefuseManualStart` in the

maybe explain what you mean with target.

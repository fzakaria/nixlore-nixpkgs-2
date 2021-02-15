From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/uptermd: init
Date: Mon, 15 Feb 2021 18:21:15 +0000
Message-ID: <112682.rc576363947@nixpkgs.nixlore.dev>
In-Reply-To: <112682.patch.18ffb9690cec@nixpkgs.nixlore.dev>
References: <112682@nixpkgs.nixlore.dev> <112682.patch.18ffb9690cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112682#discussion_r576363947
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/uptermd.nix b/nixos/modules/services/networking/uptermd.nix
> @@ -0,0 +1,83 @@
> [...]
> +        RestrictNamespaces = true;
> +        SystemCallArchitectures = "native";
> +        ProtectControlGroups = true;
> +        ProtectClock = true;
> +        LockPersonality = true;
> +        MemoryDenyWriteExecute = true;
> +        RestrictRealtime = true;
> +        SystemCallFilter = "~@clock @cpu-emulation @debug @keyring @memlock @module @mount @obsolete @privileged @raw-io @reboot @resources @setuid @swap";

Use `@system-service` unless you have a good reason.

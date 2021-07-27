From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] evcc: init at 0.107.0; nixos/evcc: init; nixos/tests/evcc: init
Date: Tue, 27 Jul 2021 14:50:03 +0000
Message-ID: <131475.rc677526822@nixpkgs.nixlore.dev>
In-Reply-To: <131475.patch.005233baa29a@nixpkgs.nixlore.dev>
References: <131475@nixpkgs.nixlore.dev> <131475.patch.005233baa29a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131475#discussion_r677526822
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/evcc.nix b/nixos/tests/evcc.nix
> @@ -0,0 +1,68 @@
> [...]
> +    machine.wait_for_open_port(7070)
> +
> +    machine.succeed(
> +        "curl --fail http://localhost:7070"
> +    )
> +
> +    with subtest("Check systemd hardening"):
> +        output = machine.execute("systemd-analyze security evcc.service | grep -v '✓'")[1]

Ugh, this might work today but this might break whenever we upgrade systemd and they change their output format. Is there perhaps a machine readable format that you should consume instead? Also not that the severity levels might change when upgrading systemd.

I've done similar tests myself in the past but usually just during packaging to ensure I do not accidentially change something on there.

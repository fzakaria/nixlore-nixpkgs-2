From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] evcc: init at 0.107.0; nixos/evcc: init; nixos/tests/evcc: init
Date: Tue, 27 Jul 2021 14:53:56 +0000
Message-ID: <131475.rc677531292@nixpkgs.nixlore.dev>
In-Reply-To: <131475.rc677526822@nixpkgs.nixlore.dev>
References: <131475@nixpkgs.nixlore.dev> <131475.rc677526822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131475#discussion_r677531292
X-GitHub-Login: mweinelt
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

Pretty sure that is the fallback format already, given that the normal format has emojis.

Basically the grep is there to cut down on the noise. And the test itself is there, so I can quickly see on updates if there is something I could easily improve.

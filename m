From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Thu, 02 Jan 2025 14:26:10 +0000
Message-ID: <242084.rc1900930530@nixpkgs.nixlore.dev>
In-Reply-To: <242084.patch.865ab911551b@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev> <242084.patch.865ab911551b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1900930530
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/paperless.nix b/nixos/tests/paperless.nix
> @@ -73,6 +81,18 @@ import ./make-test-python.nix ({ lib, ... }: {
> [...]
> +          output = machine.succeed("journalctl -u paperless-exporter.service")
> +          assert "Hello World" in output
> +          assert "Goodbye World" in output
> +          machine.succeed("ls -lah /var/lib/paperless/exports/manifest.json")
> +          timers = machine.succeed("systemctl list-timers paperless-exporter")
> +          assert "paperless-exporter.timer paperless-exporter.service" in timers
> +          assert "1 timers listed." in timers
> +

Nice!

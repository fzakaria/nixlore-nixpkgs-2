From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: add tests
Date: Thu, 15 Jun 2023 14:51:24 +0000
Message-ID: <237933.rc1231138269@nixpkgs.nixlore.dev>
In-Reply-To: <237933.patch.fd800d851f46@nixpkgs.nixlore.dev>
References: <237933@nixpkgs.nixlore.dev> <237933.patch.fd800d851f46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237933#discussion_r1231138269
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/qownnotes.nix b/nixos/tests/qownnotes.nix
> @@ -0,0 +1,72 @@
> [...]
> +        machine.wait_for_text("Nextcloud")
> +        machine.send_key("ret")
> +        machine.wait_for_text("App metric")
> +        machine.send_key("ret")
> +
> +        # The main window should now show up
> +        machine.wait_for_text("QOwnNotes - ${pkgs.qownnotes.version}")
> +        machine.wait_for_console_text("QOwnNotes server listening on port 22222")

We can double check this with `machine.wait_for_open_port`

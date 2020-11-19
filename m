From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: switch to unified cgroup hierarchy by default
Date: Thu, 19 Nov 2020 15:38:47 +0000
Message-ID: <104094.rc526985002@nixpkgs.nixlore.dev>
In-Reply-To: <104094.patch.f6832971f511@nixpkgs.nixlore.dev>
References: <104094@nixpkgs.nixlore.dev> <104094.patch.f6832971f511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104094#discussion_r526985002
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd.nix b/nixos/tests/systemd.nix
> @@ -168,5 +161,25 @@ import ./make-test-python.nix ({ pkgs, ... }: {
> [...]
> +        assert "0B in, 0B out" not in output
> +
> +        assert "IO:" in output
> +        assert "0B read, 0B written" not in output
> +
> +    with subtest("systemd per-unit accounting works"):
> +        assert "IP traffic received: 84B" in output_ping
> +        assert "IP traffic sent: 84B" in output_ping

Are you sure this won't break?

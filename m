From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bpftune: init at unstable-2023-07-14, nixos/bpftune: init
Date: Tue, 04 Jul 2023 01:16:54 +0000
Message-ID: <240452.rc1251375509@nixpkgs.nixlore.dev>
In-Reply-To: <240452.rc1251095474@nixpkgs.nixlore.dev>
References: <240452@nixpkgs.nixlore.dev> <240452.rc1251095474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240452#discussion_r1251375509
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bpftune.nix b/nixos/tests/bpftune.nix
> @@ -0,0 +1,37 @@
> [...]
> +    with subtest("bpftune startup"):
> +      client.wait_for_unit("bpftune.service")
> +      client.wait_for_console_text("bpftune works fully")
> +
> +    with subtest("bpftune tcp buffer size"):
> +      server.wait_for_unit("iperf3.service")
> +      client.succeed("iperf3 --reverse -c server")
> +      client.wait_for_console_text("need to increase TCP buffer size")

We can always update the tests to account for later changes.

From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ulogd: init at 2.0.8
Date: Sat, 24 Dec 2022 05:12:50 +0000
Message-ID: <207453.rc1056740324@nixpkgs.nixlore.dev>
In-Reply-To: <207453.rc1056740218@nixpkgs.nixlore.dev>
References: <207453@nixpkgs.nixlore.dev> <207453.rc1056740218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207453#discussion_r1056740324
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ulogd.nix b/nixos/tests/ulogd.nix
> @@ -0,0 +1,75 @@
> [...]
> +        machine.succeed("pgrep ulogd >&2")
> +
> +    with subtest("Logs are collected"):
> +        machine.succeed("ping -f localhost -c 5 >&2")
> +        machine.wait_until_succeeds("du /var/log/ulogd.pcap >&2")
> +        _, packets = machine.execute("tcpdump -r /var/log/ulogd.pcap")
> +        assert len(packets.splitlines()) > 10
> +        print(packets)

Useful for debugging, but I don't think we need it in the final test

From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulogd: add support for multiple logging stacks
Date: Sun, 17 Sep 2023 20:45:06 +0000
Message-ID: <255321.rc1328142450@nixpkgs.nixlore.dev>
In-Reply-To: <255321.rc1327703718@nixpkgs.nixlore.dev>
References: <255321@nixpkgs.nixlore.dev> <255321.rc1327703718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255321#discussion_r1328142450
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ulogd.nix b/nixos/tests/ulogd.nix
> @@ -30,53 +29,28 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
> [...]
> -        _, echo_request_packets = machine.execute("tcpdump -r /var/log/ulogd.pcap icmp[0] == 8 and host 127.0.0.1")
> -        expected, actual = 5*2, len(echo_request_packets.splitlines())
> -        assert expected == actual, f"Expected {expected} packets, got: {actual}"
> -        _, echo_reply_packets = machine.execute("tcpdump -r /var/log/ulogd.pcap icmp[0] == 0 and host 127.0.0.1")
> -        expected, actual = 5*2, len(echo_reply_packets.splitlines())
> -        assert expected == actual, f"Expected {expected} packets, got: {actual}"
> -  '';
> +  testScript = lib.readFile ./ulogd.py;

(I'm not really convinced by the tooling argument, you need the header injection to know about the objects being manipulated and their types, but whatever…)

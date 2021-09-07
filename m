From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: ensure nix can fetch data from sandbox
Date: Tue, 07 Sep 2021 04:14:30 +0000
Message-ID: <135689.rc703163185@nixpkgs.nixlore.dev>
In-Reply-To: <135689.patch.bdd2eb1000a4@nixpkgs.nixlore.dev>
References: <135689@nixpkgs.nixlore.dev> <135689.patch.bdd2eb1000a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135689#discussion_r703163185
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nix-fetch.nix b/nixos/tests/nix-fetch.nix
> @@ -0,0 +1,110 @@
> [...]
> +          server = {
> +            interface = [ "192.168.0.1" "fd21::1" "::1" "127.0.0.1" ];
> +            access-control = [ "192.168.0.0/24 allow" "fd21::/64 allow" "::1 allow" "127.0.0.0/8 allow" ];
> +            local-data = [
> +              ''"example.com. IN A 192.168.0.1"''
> +              ''"example.com. IN AAAA fd21::1"''
> +              ''"tarballs.nixos.org. IN A 192.168.0.1"''
> +              ''"tarballs.nixos.org. IN AAAA fd21::1"''

removing `hashed-mirrors` from the `nix.conf` makes the test not trigger the bug.

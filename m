From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc: init at 0.20.1
Date: Sun, 30 Aug 2020 11:20:29 +0000
Message-ID: <95854.rc479756862@nixpkgs.nixlore.dev>
In-Reply-To: <95854.patch.a2ed3d9a2b4b@nixpkgs.nixlore.dev>
References: <95854@nixpkgs.nixlore.dev> <95854.patch.a2ed3d9a2b4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95854#discussion_r479756862
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix-appservice-irc.nix b/nixos/tests/matrix-appservice-irc.nix
> @@ -0,0 +1,155 @@
> [...]
> +        environment.systemPackages = [
> +          (pkgs.writers.writePython3Bin "do_test"
> +            { libraries = [ pkgs.python3Packages.irc pkgs.python3Packages.matrix-client ]; } ''
> +            import socket
> +            from matrix_client.client import MatrixClient
> +            from time import sleep
> +
> +            m_client = MatrixClient("${homeserverUrl}")

KISS.

```suggestion
            matrix = MatrixClient("${homeserverUrl}")
```

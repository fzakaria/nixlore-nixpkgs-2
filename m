From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switch-to-configuration: Document and test handling of socket-activated services
Date: Sat, 26 Feb 2022 00:28:55 +0000
Message-ID: <161838.rc815235545@nixpkgs.nixlore.dev>
In-Reply-To: <161838.patch.f6ad15fd8c6d@nixpkgs.nixlore.dev>
References: <161838@nixpkgs.nixlore.dev> <161838.patch.f6ad15fd8c6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161838#discussion_r815235545
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
> @@ -675,7 +758,91 @@ import ./make-test-python.nix ({ pkgs, ...} : {
> [...]
> +        if machine.succeed("socat - UNIX-CONNECT:/run/test.sock") != "hello":
> +            raise Exception("Socket was not properly activated after the service was restarted")
> +
> +        # Changing an activated service with stopIfChanged=true and ExecStop= stops the socket
> +        # to prevent races. This also changes the reload trigger which is ignored because the
> +        # unit needs to be restarted anyway
> +        out = switch_to_specialisation("${machine}", "simple-socket-stop-if-changed-and-execstop")
> +        assert_contains(out, "stopping the following units: socket-activated.service, socket-activated.socket\n")

This switches from a non-ExecStop service to an ExecStop one, so it doesn't need to stop the socket yet, but does need to do so on the next switch, even when ExecStop is removed.

From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Sun, 20 Nov 2022 10:56:56 +0000
Message-ID: <192285.r1187247030@nixpkgs.nixlore.dev>
In-Reply-To: <192285@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#pullrequestreview-1187247030
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There seems to be a conflict when running both pleroma and akkoma:

```
Nov 20 10:47:54 nix systemd[1]: Starting Akkoma social network...
Nov 20 10:47:56 nix akkoma-env[51533]: 10:47:56.865 [info] Migrations already up
Nov 20 10:48:11 nix akkoma-env[51580]: Protocol 'inet_tcp': the name pleroma@127.0.0.1 seems to be in use by another Erlang node
Nov 20 10:48:11 nix systemd[1]: akkoma.service: Main process exited, code=exited, status=1/FAILURE
Nov 20 10:49:27 nix systemd[1]: akkoma.service: start-post operation timed out. Terminating.
Nov 20 10:49:27 nix akkoma-socket[51582]: /nix/store/0nnrskl31gvziii4k9q27293rzlzwr7a-akkoma-socket/bin/akkoma-socket: line 1: COPROC_PID: unbound variable
Nov 20 10:49:27 nix akkoma-socket[51582]: /nix/store/0nnrskl31gvziii4k9q27293rzlzwr7a-akkoma-socket/bin/akkoma-socket: line 1: COPROC_PID: unbound variable
Nov 20 10:49:27 nix systemd[1]: akkoma.service: Control process exited, code=exited, status=1/FAILURE
Nov 20 10:49:27 nix systemd[1]: akkoma.service: Failed with result 'exit-code'.
Nov 20 10:49:27 nix systemd[1]: Failed to start Akkoma social network.
Nov 20 10:49:27 nix systemd[1]: akkoma.service: Consumed 9.093s CPU time, received 222B IP traffic, sent 342B IP traffic.
```

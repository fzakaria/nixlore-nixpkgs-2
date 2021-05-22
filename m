From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mjolnir: init at 1.1.20, nixos/mjolnir: init, nixos/pantalaimon: init
Date: Sat, 22 May 2021 13:55:43 +0000
Message-ID: <123896.rc637407051@nixpkgs.nixlore.dev>
In-Reply-To: <123896.rc637345764@nixpkgs.nixlore.dev>
References: <123896@nixpkgs.nixlore.dev> <123896.rc637345764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123896#discussion_r637407051
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mjolnir.nix b/nixos/modules/services/misc/mjolnir.nix
> @@ -0,0 +1,438 @@
> [...]
> +      wants = [ "network-online.target" ] ++ optionals (cfg.pantalaimon.enable) [ "pantalaimon.service" ];
> +      after = [ "network-online.target" ] ++ optionals (cfg.pantalaimon.enable) [ "pantalaimon.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        ExecStart = ''${pkgs.mjolnir}/bin/mjolnir'';
> +        ExecStartPre = mkIf (cfg.pantalaimon.enable) [
> +          # pantalaimon needs a few seconds to start ...

I had the situation, that on a new boot (or when pantalaimon wasn't running) the startup failed but the service did not exit with an error code > 0. With `Restart=always` and `RestartSec=5`:

```
[INFO] [index] Starting bot...
[DEBUG] [MatrixHttpClient (REQ-1)] GET http://localhost:8009/_matrix/client/r0/joined_rooms
[ERROR] [MatrixHttpClient (REQ-1)] Error: connect ECONNREFUSED 127.0.0.1:8009
    at TCPConnectWrap.afterConnect [as oncomplete] (net.js:1146:16) {
  errno: -111,
  code: 'ECONNREFUSED',
  syscall: 'connect',
  address: '127.0.0.1',
  port: 8009
}
(node:27088) UnhandledPromiseRejectionWarning: Error: connect ECONNREFUSED 127.0.0.1:8009
    at TCPConnectWrap.afterConnect [as oncomplete] (net.js:1146:16)
(Use `node --trace-warnings ...` to show where the warning was created)
(node:27088) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 1)
(node:27088) [DEP0018] DeprecationWarning: Unhandled promise rejections are deprecated. In the future, promise rejections that are not handled will terminate the Node.js process with a non-zero exit code.
mjolnir.service: Succeeded.
mjolnir.service: Scheduled restart job, restart counter is at 1.
Stopped mjolnir - a moderation tool for Matrix.
Starting mjolnir - a moderation tool for Matrix...
Started mjolnir - a moderation tool for Matrix.
[INFO] [index] Starting bot...
[DEBUG] [MatrixHttpClient (REQ-1)] GET http://localhost:8009/_matrix/client/r0/joined_rooms
[INFO] [index] Resolving protected rooms...
[INFO] [index] Resolving management room...
...
```

Thats also why I've added the `network-online.target`.

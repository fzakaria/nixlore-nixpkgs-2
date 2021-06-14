From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mjolnir: init at 1.1.20, nixos/mjolnir: init, nixos/pantalaimon: init
Date: Mon, 14 Jun 2021 15:15:25 +0000
Message-ID: <123896.rc651041787@nixpkgs.nixlore.dev>
In-Reply-To: <123896.patch.87ef832e49f9@nixpkgs.nixlore.dev>
References: <123896@nixpkgs.nixlore.dev> <123896.patch.87ef832e49f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123896#discussion_r651041787
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mjolnir.nix b/nixos/modules/services/matrix/mjolnir.nix
> @@ -0,0 +1,239 @@
> +{ config, lib, pkgs, ... }:

The service is in a restart loop by default when connecting to an EMS hosted Matrix:
```
Jun 14 15:14:45 kif systemd[1]: Started mjolnir - a moderation tool for Matrix.
Jun 14 15:14:45 kif mjolnir[22947]: Mon, 14 Jun 2021 15:14:45 GMT [INFO] [index] Starting bot...
Jun 14 15:14:46 kif mjolnir[22947]: Mon, 14 Jun 2021 15:14:46 GMT [INFO] [index] Resolving protected rooms...
Jun 14 15:14:46 kif mjolnir[22947]: Mon, 14 Jun 2021 15:14:46 GMT [INFO] [index] Resolving management room...
Jun 14 15:14:47 kif mjolnir[22947]: Mon, 14 Jun 2021 15:14:47 GMT [ERROR] [MatrixHttpClient (REQ-4)] {
Jun 14 15:14:47 kif mjolnir[22947]:   consent_uri: 'https://xxx.ems.host/_matrix/consent?u=xxx&h=xxx',
Jun 14 15:14:47 kif mjolnir[22947]:   errcode: 'M_CONSENT_NOT_GIVEN',
Jun 14 15:14:47 kif mjolnir[22947]:   error: 'To continue using this homeserver you must review and agree to our terms and conditions at https://xxx.ems.host/_matrix/consent?u=xxx&h=xxx.'
Jun 14 15:14:47 kif mjolnir[22947]: }
Jun 14 15:14:47 kif mjolnir[22947]: (node:22947) UnhandledPromiseRejectionWarning: #<IncomingMessage>
Jun 14 15:14:47 kif mjolnir[22947]: (node:22947) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 1)
Jun 14 15:14:47 kif mjolnir[22947]: (node:22947) [DEP0018] DeprecationWarning: Unhandled promise rejections are deprecated. In the future, promise rejections that are not handled will terminate the Node.js process with a non-zero exit code.
Jun 14 15:14:47 kif systemd[1]: mjolnir.service: Succeeded.
Jun 14 15:14:47 kif systemd[1]: mjolnir.service: Consumed 495ms CPU time, received 3.1K IP traffic, sent 1.9K IP traffic.
```
I'm a bit surprised it is "Succeeded" instead of failed here, but perhaps this is a bug in mjolnir?

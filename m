From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.http2 not building on aarch64-darwin
Date: Tue, 01 Feb 2022 00:55:05 +0000
Message-ID: <157619.c1026364228@nixpkgs.nixlore.dev>
In-Reply-To: <157619@nixpkgs.nixlore.dev>
References: <157619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157619#issuecomment-1026364228
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is failing with sandbox on:
```
HTTP2.Server
  server
spec: Network.Socket.bind: permission denied (Operation not permitted)
    handles normal cases FAILED [1]

Failures:

  test/HTTP2/ServerSpec.hs:33:9: 
  1) HTTP2.Server.server handles normal cases
       uncaught exception: IOException of type PermissionDenied
       Network.Socket.connect: <socket: 3>: permission denied (Operation not permitted)

  To rerun use: --match "/HTTP2.Server/server/handles normal cases/"
```
this is failing when sandboxing is off:
```
HTTP2.Server
  server
spec: Network.Socket.bind: resource busy (Address already in use)
    handles normal cases FAILED [1]

Failures:

  test/HTTP2/ServerSpec.hs:130:9: 
  1) HTTP2.Server.server handles normal cases
       expected: Just (Status {statusCode = 405, statusMessage = "Method Not Allowed"})
        but got: Just (Status {statusCode = 404, statusMessage = "fixme"})

  To rerun use: --match "/HTTP2.Server/server/handles normal cases/"
```

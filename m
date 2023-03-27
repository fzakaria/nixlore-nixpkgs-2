From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginxQuic: 3be953161026 -> 0af598651e33
Date: Mon, 27 Mar 2023 12:56:03 +0000
Message-ID: <207248.c1485065751@nixpkgs.nixlore.dev>
In-Reply-To: <207248@nixpkgs.nixlore.dev>
References: <207248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207248#issuecomment-1485065751
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks PROXY protocol. Uncertain if it was already like this before (?).

```
          (if ssl && vhost.http3 then "
          # UDP listener for **QUIC+HTTP/3
          listen ${addr}:${toString port} http3 "
          + optionalString vhost.default "default_server "
          + optionalString vhost.reuseport "reuseport "
          + optionalString proxyProtocol "proxy_protocol "
```
You just need to delete this line in the http3 block:
```
          + optionalString proxyProtocol "proxy_protocol "
```

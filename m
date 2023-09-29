From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unit circular dependency when binding systemd.sockets.*.socketConfig.BindToDevice to a Wireguard interface
Date: Fri, 29 Sep 2023 10:21:07 +0000
Message-ID: <258013.c1740657031@nixpkgs.nixlore.dev>
In-Reply-To: <258013@nixpkgs.nixlore.dev>
References: <258013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258013#issuecomment-1740657031
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround:

Declare that the socket should `After=wireguard-wg0.service`

```
  systemd.sockets.http-proxy = {
    listenStreams = [ "0.0.0.0:80" ];
    socketConfig = {
      Accept = false;
      BindToDevice = "wg0";
    };
    after = [ "wireguard-wg0.service" ];
    wantedBy = [ "sockets.target" ];
  };
```

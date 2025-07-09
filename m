From: "stefankreutz" <stefankreutz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Miniflux: Permissions in systemd service make it difficult to use UNIX sockets
Date: Wed, 09 Jul 2025 19:11:26 +0000
Message-ID: <177284.c3053725193@nixpkgs.nixlore.dev>
In-Reply-To: <177284@nixpkgs.nixlore.dev>
References: <177284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177284#issuecomment-3053725193
X-GitHub-Login: stefankreutz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, you can enable [experimental systemd socket activation for Miniflux](https://github.com/miniflux/website/blob/c0f1501c3713b34de1540fe79d79bcb4043054c9/content/docs/howto.md#systemd-socket-activation-). This way, you can specify the group and mode of the socket file.

```
  systemd.services.miniflux = {
    requires = [ "miniflux.socket" ];
    after = [ "miniflux.socket" ];
    serviceConfig.NonBlocking = true;
  };
  systemd.sockets.miniflux = {
    description = "Miniflux socket";
    wantedBy = [ "sockets.target" ];
    listenStreams = [ "/run/miniflux.sock" ];
    socketConfig = {
      SocketGroup = "caddy";
      SocketMode = "0660";
      NoDelay = true;
    };
  };
```

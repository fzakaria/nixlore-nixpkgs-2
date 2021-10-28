From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard systemd unit dependencies are broken
Date: Thu, 28 Oct 2021 17:57:27 +0000
Message-ID: <142152.c954072793@nixpkgs.nixlore.dev>
In-Reply-To: <142152@nixpkgs.nixlore.dev>
References: <142152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142152#issuecomment-954072793
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue. My workaround is let the service using wireguard interface depend on the wireguard service.

```
  systemd.services.my_service =
    let
      wireguard_service = "wireguard-${interface}.service";
    in
    {
      after = [ "${wireguard_service}" ];
      bindsTo = [ "${wireguard_service}" ];
      partOf = [ "${wireguard_service}" ];
    };
```

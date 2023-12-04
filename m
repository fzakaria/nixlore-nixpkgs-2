From: "b-m-f" <b-m-f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails due to wg-quick
Date: Mon, 04 Dec 2023 19:31:24 +0000
Message-ID: <228055.c1839337654@nixpkgs.nixlore.dev>
In-Reply-To: <228055@nixpkgs.nixlore.dev>
References: <228055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228055#issuecomment-1839337654
X-GitHub-Login: b-m-f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone finding this.

You can add an activationScript to remove the interfaces as a workaround.
PostDown does not work.

```
  system.activationScripts = {
    fix-wireguard-activation = ''
      ${pkgs.iproute2}/bin/ip link del wg0
     '';
  };

```

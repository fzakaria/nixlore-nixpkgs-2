From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: ensure ipv4 forwarding is enabled
Date: Wed, 12 May 2021 16:25:17 +0000
Message-ID: <122099.c839917975@nixpkgs.nixlore.dev>
In-Reply-To: <122099@nixpkgs.nixlore.dev>
References: <122099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122099#issuecomment-839917975
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this change broke evaluation when both docker and NAT are enabled, so this:

```nix
{
  networking.nat.enable = true;
  virtualisation.docker.enable = true;
}
```
leads to this:
```
error: The unique option `boot.kernel.sysctl.net.ipv4.conf.all.forwarding' is defined multiple times. Definition values:
       - In `/nix/store/fh7qqd2j7zkhfjzj31njl9k66b0fl3p3-source/nixos/modules/virtualisation/docker.nix': true
       - In `/nix/store/fh7qqd2j7zkhfjzj31njl9k66b0fl3p3-source/nixos/modules/services/networking/nat.nix': true
(use '--show-trace' to show detailed location information)
```

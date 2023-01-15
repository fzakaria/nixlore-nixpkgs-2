From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services.openssh: support freeform settings
Date: Sun, 15 Jan 2023 20:13:38 +0000
Message-ID: <193757.c1383240845@nixpkgs.nixlore.dev>
In-Reply-To: <193757@nixpkgs.nixlore.dev>
References: <193757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193757#issuecomment-1383240845
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On current `master` I get the following error:

```
$ nix build --trace -f nixos system
error: unrecognised flag '--trace'
Try 'nix --help' for more information.
```

I'm not sure if this PR triggered it, but looks plausible. my `configuration.nix` is trivial WRT `openssh`: 

```
$ grep openssh /etc/nixos/configuration.nix
  services.openssh.forwardX11 = true;
  services.openssh.enable = true;
```

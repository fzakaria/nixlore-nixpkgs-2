From: "rafael-brandao" <rafael-brandao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix won't escape '%' char in systemd configurations.
Date: Tue, 21 May 2024 14:17:58 +0000
Message-ID: <180190.c2122746294@nixpkgs.nixlore.dev>
In-Reply-To: <180190@nixpkgs.nixlore.dev>
References: <180190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180190#issuecomment-2122746294
X-GitHub-Login: rafael-brandao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled upon the [solution](https://github.com/NixOS/nixpkgs/issues/27535#issuecomment-1947675347) when looking at [this issue](https://github.com/NixOS/nixpkgs/issues/27535).

It consists in overriding nix-daemon environment variables declaratively:

```nix
{config, lib, pkgs, ...}:

with lib;
{
  networking.proxy.default = mkDefault "http://me:Complex%passwD@proxy.my-company:1234";
  
  # Put another '%' char to escape it correctely in systemd config
  systemd.services.nix-daemon.environment = {
    http_proxy = mkForce "http://me:Complex%%passwD@proxy.my-company:1234";
    https_proxy = mkForce "http://me:Complex%%passwD@proxy.my-company:1234";
    ftp_proxy = mkForce "http://me:Complex%%passwD@proxy.my-company:1234";
    rsync_proxy = mkForce "http://me:Complex%%passwD@proxy.my-company:1234";
  };

# rest of system configuration ....
}
```

Ideally, a secret management tool like sops-nix or agenix should be used to prevent secret leaking in nix store.

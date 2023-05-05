From: "hissssst" <hissssst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: add meta section to modules
Date: Fri, 05 May 2023 19:03:54 +0000
Message-ID: <208161.c1536657570@nixpkgs.nixlore.dev>
In-Reply-To: <208161@nixpkgs.nixlore.dev>
References: <208161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208161#issuecomment-1536657570
X-GitHub-Login: hissssst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've switched to another commit already. Here's the service config

```nix
{ config, pkgs, lib, ... }:
{
  services.nginx = {
    enable = true;

    # Comperssions
    recommendedBrotliSettings = true;
    recommendedGzipSettings = true;
    recommendedZstdSettings = true;

    recommendedOptimisation = true;
    recommendedProxySettings = true;
    enableReload = true;

    upstreams.onewindow.servers = { "127.0.0.1:4000" = {}; };

    commonHttpConfig = ''
    '';
  };
}
```

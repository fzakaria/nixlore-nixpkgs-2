From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: introduce several new options
Date: Mon, 10 Jan 2022 03:29:32 +0000
Message-ID: <147973.rc780877226@nixpkgs.nixlore.dev>
In-Reply-To: <147973.rc780859976@nixpkgs.nixlore.dev>
References: <147973@nixpkgs.nixlore.dev> <147973.rc780859976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147973#discussion_r780877226
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -4,111 +4,159 @@ with lib;
> [...]
> +    let
> +      sslCertDir = config.security.acme.certs.${hostOpts.useACMEHost}.directory;
> +    in
>        ''
> -    else
> -      adaptedConfig;
> +        ${hostOpts.hostName} ${concatStringsSep " " hostOpts.serverAliases} {
> +          bind ${concatStringsSep " " hostOpts.listenAddresses}

> I noticed that by default `listenAddresses` is empty, which makes Caddy fail to bind.

I didn't notice this... I specifically read `caddy` documentation and tested this. When left blank it uses the default behavior. Verified again right now against `master` revision https://github.com/NixOS/nixpkgs/commit/f6ee491278eb30e4619253fef211f1c1a92f8f65 using this `configuration.nix` file:
```nix
{ config, lib, pkgs, ... }:
let
  root = pkgs.writeTextDir "index.html" ''
    <html>
      <body>
        <p>it works</p>
      </body>
    </html>
  '';
in
{
  networking.firewall.allowedTCPPorts = [ 80 443 ];

  services.caddy.enable = true;
  services.caddy.virtualHosts.localhost = {
    extraConfig = ''
      root * ${root}
      file_server
    '';
  };
}
```
And...
```
[root@caddy:~]# netstat -tulpn
Active Internet connections (only servers)
Proto Recv-Q Send-Q Local Address           Foreign Address         State       PID/Program name    
tcp        0      0 127.0.0.1:2019          0.0.0.0:*               LISTEN      424/caddy           
tcp6       0      0 :::443                  :::*                    LISTEN      424/caddy           
tcp6       0      0 :::80                   :::*                    LISTEN      424/caddy
```
Can you please provide a reproducible test and I'm happy to investigate.

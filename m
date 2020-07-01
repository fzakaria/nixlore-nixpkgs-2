From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] searx: allow running on priviledged ports.
Date: Wed, 01 Jul 2020 15:34:23 +0000
Message-ID: <91587.rc448447729@nixpkgs.nixlore.dev>
In-Reply-To: <91587.rc447274230@nixpkgs.nixlore.dev>
References: <91587@nixpkgs.nixlore.dev> <91587.rc447274230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91587#discussion_r448447729
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
> @@ -66,6 +64,9 @@ in
>          serviceConfig = {
>            User = "searx";
>            ExecStart = "${cfg.package}/bin/searx-run";
> +          StateDirectory = "searx";
> +          # Allow running the service on priviledged ports.
> +          AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];

Ok, got it... I managed to use searx as a proxy with apache, so I don't need a priviledged port either.
  
```
  # Startup a searx server.
  services.searx.enable = true;
  services.searx.configFile = "/etc/nixos/searx-config.yml";

 # Apache httpd server configuration.
  services.httpd.enable = true;
  services.httpd.package = pkgs.apacheHttpd_2_4;
  services.httpd.extraModules = [ "headers" "proxy" "proxy_http" ];
  services.httpd.virtualHosts."searx.example.com" = {
    extraConfig = ''
      ProxyPass "/" "http://127.0.0.1:8100/"
      ProxyPassReverse "/" "http://127.0.0.1:8100/"
    '';
  };
```

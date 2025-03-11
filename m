From: "dotboris" <dotboris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onlyoffice-documentserver: init at 7.1.1-23; nixos/onlyoffice: init
Date: Tue, 11 Mar 2025 02:04:29 +0000
Message-ID: <181258.c2712304149@nixpkgs.nixlore.dev>
In-Reply-To: <181258@nixpkgs.nixlore.dev>
References: <181258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181258#issuecomment-2712304149
X-GitHub-Login: dotboris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone hitting the issue where `onlyoffice` misbehaves when behind a reverse proxy and tries to redirect to the wrong protocol / port, I have a solution / workaround:

```nix
services = {
  onlyoffice = {
    port = 8008;
    enable = true;
    hostname = "example.com";
  };
  nginx.virtualHosts."example.com" = {
    extraConfig = ''
      # Force nginx to return relative redirects. This lets the browser
      # figure out the full URL. This ends up working better because it's in
      # front of the reverse proxy and has the right protocol, hostname & port.
      absolute_redirect off;
    '';
    listen = [
      {
        port = 8009;
        addr = "127.0.0.1";
      }
    ];
  };
};
```

In my case I have `traefik` (https on port 443) -> `nginx` (http on port 8009) -> `onlyoffice` (http on port 8008). When I request `https://example.com` I get redirected to `http://example.com:8009/welcome` (wrong port and protocol). This is an issue with `nginx`. When it performs a redirect it does so by building an absolute URL based on request and or config. I'm not sure what happens under the hood but it ends up picking http as the protocol and 8009 as the port. This matches the server config and not the request.

Setting `absolute_redirect off;` works around this by telling `nginx` to use relative redirects. So instead of trying to redirect `http://example.com:8009/welcome` it just redirects to `/welcome`. This leaves the browser to figure out how to build the final URL. Since it's talking to the first reverse proxy in the chain (`traefik` in my case) it already has the right scheme, host and port in hand and figured out correctly that the final URL should be `https://example.com/welcome`.

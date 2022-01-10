From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] novnc: init at 1.3.0
Date: Mon, 10 Jan 2022 02:16:25 +0000
Message-ID: <153540.c1008492032@nixpkgs.nixlore.dev>
In-Reply-To: <153540@nixpkgs.nixlore.dev>
References: <153540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153540#issuecomment-1008492032
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way I am currently using it is with nginx
```nix
services.nginx.virtualHosts."<name>" = {
        root = ${pkgs.novnc};

        locations."/websockify" = {
          proxyWebsockets = true;
          proxyPass = "http://[::1]:14000";
          extraConfig = ''
            proxy_read_timeout 61s;
            proxy_buffering off;
            proxy_set_header Host            $host;
          '';
        };
        locations."/" = {
          index = "vnc.html";
        };
};
```
I am not entirely sure how to pack it into more user friendly way as I mostly saw it is being embed into another applications e.g. [Proxmox](https://www.proxmox.com/en/). And I didn't test if it would work if open from file system as well (browser may not be happy on remote access). User also may be more happy with other way to serve the file e.g. Apache rather than pre-defined way.

The utils included in the package on the other hand, using websockify, which is another python package. I am not sure if I should make these utils globally available https://search.nixos.org/packages?channel=21.11&show=python39Packages.websockify&from=0&size=50&sort=relevance&type=packages&query=websockify+

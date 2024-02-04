From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homepage-dashboard: init at 0.6.21
Date: Sun, 04 Feb 2024 11:05:28 +0000
Message-ID: <243094.c1925703643@nixpkgs.nixlore.dev>
In-Reply-To: <243094@nixpkgs.nixlore.dev>
References: <243094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243094#issuecomment-1925703643
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This software advertises itself as a "fully static" dashboard (https://gethomepage.dev/v0.7.3/) that is configurable with yaml, but when I look here I find it runs node as a service and lacks declarative configuration support?
> 
> Can we add a NixOS settings option?

For now I'm doing this:

```nix
...
let
  # Attrset of filenames (/var/lib/private/homepage-dashboard/${attr}) to
  # content.
  #
  # For configuration options and examples, please see:
  # https://gethomepage.dev/latest/configs/.
  settingsRaw = {
    "bookmarks.yaml" = ''
      #- Developer:
      #    - Github:
      #        - abbr: GH2
      #          href: https://github.com/
    '';

    "custom.css" = ''
    '';

    "custom.js" = ''
    '';

    "docker.yaml" = ''
    '';

    "kubernetes.yaml" = ''
    '';

    "services.yaml" = ''
      - local services:
          - My First Service1:
              href: http://localhost/
              description: Homepage is awesome
          - My First Service2:
              href: http://localhost/
              description: Homepage is awesome
          - Gitea:
              href: http://localhost/
              icon: gitea
              description: Git repository hosting, issue tracking and CI server
    '';

    "settings.yaml" = ''
      title: My Awesome Homepage
      background: https://images.unsplash.com/photo-1502790671504-542ad42d5189?auto=format&fit=crop&w=2560&q=80
      #background: https://wallpapercave.com/wp/wp2561067.jpg
    '';

    "widgets.yaml" = ''
      - resources:
          cpu: true
          memory: true
          disk: /

      #- search:
      #    provider: duckduckgo
      #    target: _blank
    '';
  };
in
...
  systemd.tmpfiles.rules =
    lib.mapAttrsToList (n: v: ''L+ /var/lib/private/homepage-dashboard/${n} - - - - ${builtins.toFile n v}'') settingsRaw;
...
```

Seeing how the service instantly reloads changed YAML files, I think we should have *opt-in* declarative config, in case people want imperative configuration (which homepage-dashboard does so well).

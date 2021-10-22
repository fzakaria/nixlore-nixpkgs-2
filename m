From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS/Discourse: can't download PDF
Date: Fri, 22 Oct 2021 16:28:55 +0000
Message-ID: <142528.c949784166@nixpkgs.nixlore.dev>
In-Reply-To: <142528@nixpkgs.nixlore.dev>
References: <142528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142528#issuecomment-949784166
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works and should be safer:

```nix
    services.nginx = {
      virtualHosts.${config.services.discourse.hostname} = {
        locations."~ ^/nix/store/.*discourse.*/share/discourse/public" = {
          extraConfig = ''
            root /;
            internal;
          '';
        };
      };
    };
```

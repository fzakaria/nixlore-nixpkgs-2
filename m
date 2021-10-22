From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS/Discourse: can't download PDF
Date: Fri, 22 Oct 2021 16:24:33 +0000
Message-ID: <142528.c949780214@nixpkgs.nixlore.dev>
In-Reply-To: <142528@nixpkgs.nixlore.dev>
References: <142528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142528#issuecomment-949780214
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be fixed with:

```
    services.nginx = {
      virtualHosts.${config.services.discourse.hostname} = {
        locations."~ ^/nix" = {
          extraConfig = ''
            root /;
            internal;
          '';
        };
      };
    };
```

However, I think this is probably a bad fix as is, because you might be able to trick discourse into serving arbitrary files in the /nix store.

Two possible solutions:
1. Patch Discourse so it serves files with paths like /run/discourse instead
2. Use a much more specific location regex in nginx to mitigate the issue I noted above

@talyz Do you have any other ideas?

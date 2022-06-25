From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improving NixOS support of flake
Date: Sat, 25 Jun 2022 11:52:40 +0000
Message-ID: <178837.c1166266314@nixpkgs.nixlore.dev>
In-Reply-To: <178837@nixpkgs.nixlore.dev>
References: <178837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178837#issuecomment-1166266314
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or even simpler, like this one:

```
nixosSystem = args:
  import ./nixos/lib/eval-config.nix (args // {
    modules = args.modules ++ [ {
      system.nixos.versionSuffix =
        ".${final.substring 0 8 (self.lastModifiedDate or self.lastModified or "19700101")}.${self.shortRev or "dirty"}";
      system.nixos.revision = final.mkIf (self ? rev) self.rev;
    } ] ++ optional (args ? self) {
      system.configurationRevision = final.mkIf (args.self ? rev) args.self.rev;
    };
  });
```

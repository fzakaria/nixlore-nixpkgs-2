From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Sat, 12 Feb 2022 16:37:57 +0000
Message-ID: <143134.c1037293656@nixpkgs.nixlore.dev>
In-Reply-To: <143134@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#issuecomment-1037293656
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After thinking about it for a while I'd like to change the structure of the module. Imho kanidm should be configured as such:

```nix
{ ... }: {

  services.kanidm = {
    enable = true;
    ensureDomainName = "example.org";
    settings = { ... };                 # currently serverSettings
    pam = { # or maybe call it unix?
      enable = true;
      settings = { .. };                # currently unixSettings
    };
  };

  programs.kanidm = {
    enable = true;
    settings = { .. };                  # currently clientSettings
  };

}
```

That would require moving part of the logic into `nixos/modules/programs/kanidm.nix`.

What do you think about that? I'd start with the restructuring after https://github.com/erictapen/nixpkgs/pull/2 is merged.

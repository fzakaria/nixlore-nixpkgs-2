From: "KenMacD" <KenMacD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso-wayland: service start failure
Date: Thu, 05 Sep 2024 14:33:28 +0000
Message-ID: <249364.c2331851459@nixpkgs.nixlore.dev>
In-Reply-To: <249364@nixpkgs.nixlore.dev>
References: <249364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249364#issuecomment-2331851459
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case it helps anyone, this is my current config for espanso that's been working for me:

```nix
  # Allow input access of espanso
  security.wrappers.espanso = {
    source = "${pkgs.espanso-wayland}/bin/espanso";
    capabilities = "cap_dac_override+p";
    owner = "root";
    group = "root";
  };

  services.espanso.enable = true;
  systemd.user.services.espanso = {
    serviceConfig.ExecStart = lib.mkForce "/run/wrappers/bin/espanso worker";
    # Commands needed for expansions:
    path = with pkgs; [
      bash
      dig
      gopass
    ];
  };
```

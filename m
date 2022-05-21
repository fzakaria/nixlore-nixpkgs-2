From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: add option to configure monitors.xml
Date: Sat, 21 May 2022 17:55:10 +0000
Message-ID: <107850.r980865873@nixpkgs.nixlore.dev>
In-Reply-To: <107850@nixpkgs.nixlore.dev>
References: <107850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107850#pullrequestreview-980865873
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry, I feel that this is too niche a feature to warrant a NixOS option. It does not really add anything over users customizing the contents of `/run/gdm/.config/monitors.xml` themselves, other that somewhat obscure documentation that already understaffed GNOME team would have to end up maintaining.

By the way, if you use home-manager through NixOS configuration, you can just do:
```nix
  home-manager.users.gdm = {
    home.file.".config/monitors.xml".text = ''
      <monitors version="2">
        …
      </monitors>
    '';
  };
```
Though note that `gdm` will have to be in `nix.settings.allowed-users` NixOS option in order for the home-manager activation systemd service to be able to run. This is true unless you override the NixOS option, since the option defaults to `[ "*" ]`.

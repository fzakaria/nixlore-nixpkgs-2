From: "JJ-Atkinson" <JJ-Atkinson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1password-gui doesn't support PAM
Date: Thu, 28 Mar 2024 18:05:46 +0000
Message-ID: <240810.c2025816117@nixpkgs.nixlore.dev>
In-Reply-To: <240810@nixpkgs.nixlore.dev>
References: <240810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240810#issuecomment-2025816117
X-GitHub-Login: JJ-Atkinson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't recall which of these settings were important, but these may be of aid to you since I did get the configuration working:


```nix
  programs._1password-gui = {
    enable = true;
    polkitPolicyOwners = ["jarrett"];
  };
  programs._1password.enable = true;


  security.pam.services = {
    login.u2fAuth = true;
    sudo.u2fAuth = true;
    polkit-1.u2fAuth = true;
  };

  # fully disable keyring, breaks things like 1password. Might need to figure
  # out how to start the keyring myself.
  services.gnome.gnome-keyring.enable = lib.mkForce false;
  security.pam.services.login.enableGnomeKeyring = lib.mkForce false;

```

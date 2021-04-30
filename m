From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] phosh: init at 0.10.2
Date: Fri, 30 Apr 2021 19:59:26 +0000
Message-ID: <121226.c830348028@nixpkgs.nixlore.dev>
In-Reply-To: <121226@nixpkgs.nixlore.dev>
References: <121226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121226#issuecomment-830348028
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar

> Also do we need some other patches? Because most apps do not seem to fit on the screen – even Epiphany, which is supposed to be Phosh optimized (or is that only part of GNOME 40?)

Try disabling the Docked mode in the top menu, and apps should fill the screen. Purism has [a patched version](https://source.puri.sm/Librem5/debs/gtk/-/tree/pureos/byzantium/debian/patches) of GTK that is required for some widgets/dialogs to appear correctly (like FileChooser and AboutDialog). I just pushed [a simple overlay](https://github.com/zhaofengli/librem-nixos), and here are my configurations:

```
{
  powerManagement.enable = true;
  services.upower.enable = true;
  services.upower.package = pkgs.librem.upower; # Required for Torch to work

  system.replaceRuntimeDependencies = [
    {
      original = pkgs.gtk3;
      replacement = pkgs.librem.gtk3;
    }
  ];

  # Required for a lot of things
  environment.etc."machine-info".text = ''
    CHASSIS="handset"
  '';
}
```

Besides Ephiphany, Firefox is snappier but you need [postmarketOS's userChrome.css](https://gitlab.com/postmarketOS/mobile-config-firefox/) for it to be actually usable.

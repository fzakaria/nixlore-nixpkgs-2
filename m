From: "mtoohey31" <mtoohey31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asusctl, supergfxctl: init, add nixos modules
Date: Sat, 10 Dec 2022 21:00:57 +0000
Message-ID: <201081.c1345383570@nixpkgs.nixlore.dev>
In-Reply-To: <201081@nixpkgs.nixlore.dev>
References: <201081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201081#issuecomment-1345383570
X-GitHub-Login: mtoohey31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't run into that exact issue myself, but in order to create the config file with the correct format (instead of INI) I had to add:

```nix
  environment.etc."supergfxd.conf" = {
    mode = "0644";
    source = (pkgs.formats.json { }).generate "supergfxd.conf" {
      mode = "Integrated";
      vfio_enable = true;
      vfio_save = false;
      always_reboot = false;
      no_logind = true;
      logout_timeout_s = 180;
      hotplug_type = "Asus";
    };
  };
```

I think the `mode` attribute in particular might what you need to add @andOrlando, so that the file is writeable. You'll probably want to change the contents of the config file to match your desired settings, just make sure that you provide values for all the fields, or else supergfxd will fail to deserialize it and will re-create it with the default values.

Also, I'll leave this here too in case anyone finds it useful, I also had to include the following since I'm using `hotplug_type = "Asus"`:

```nix
  systemd.services.supergfxd.path = [ pkgs.kmod pkgs.pciutils ];
```

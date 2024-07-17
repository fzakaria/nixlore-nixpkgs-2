From: "SkyWriter" <SkyWriter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso-wayland: service start failure
Date: Wed, 17 Jul 2024 13:20:43 +0000
Message-ID: <249364.c2233310532@nixpkgs.nixlore.dev>
In-Reply-To: <249364@nixpkgs.nixlore.dev>
References: <249364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249364#issuecomment-2233310532
X-GitHub-Login: SkyWriter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the core problem is that Espanso binary doesn't get proper capabilities. In the world of ordinary UNIX'es it's just a `setpcap` away. In Nix I tried the following to no avail:
- Changing the derivation to do `setpcap` as a part of the postInstall. I got a `read-only filesystem` error.
- Using system level `security.wrappers` and pointing my user level systemd ExecStart to those wrappers. For some reason Espanso failed to acknowledge those capabilities and start. Patching Espanso to forcefully try to acquire them resulted in the `permission denied` error. This may be related to those several wrappers around Espanso being executed. :man_shrugging: 

Becoming tired of it I've resorted to a hack...

### TLDR :partying_face: 

Here's what I've put into my Home Manager config:

```
  services.espanso = {
    enable = true;
    package = unstable.espanso-wayland;
    # ...
  };
  
  systemd.user.services.espanso.Service.ExecStart =
    lib.mkForce "/home/sky/.config/espanso/espanso daemon";
```

In order for this to work I had to perform the following as well:

- Copy `espanso` & `.espanso-wrapped` to ~/.config/espanso
- Change `espanso` so that it starts the newly copied `.espanso-wrapped` file
- `sudo setcap "cap_dac_override+p" ./.espanso-wrapped`

This is obviosly a hack, and will most likely break and require me to fix those Espanso binaries with mostly every update. However, this is the problem of the future Homer (tm).

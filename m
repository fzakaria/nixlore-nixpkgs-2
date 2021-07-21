From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipewire doesn't see Intel HD audio Alsa PCM devices
Date: Wed, 21 Jul 2021 21:50:41 +0000
Message-ID: <130970.c884522831@nixpkgs.nixlore.dev>
In-Reply-To: <130970@nixpkgs.nixlore.dev>
References: <130970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130970#issuecomment-884522831
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

try this 
```nix
  services.pipewire = {
    package = (pkgs.pipewire.overrideAttrs (oldAttrs: rec {
      version = "0.3.32";
      src = pkgs.fetchFromGitLab {
        domain = "gitlab.freedesktop.org";
        owner = "pipewire";
        repo = "pipewire";
        rev = version;
        sha256 = "0f5hkypiy1qjqj3frzz128668hzbi0fqmj0j21z7rp51y62dapnp";
      }; }));
    enable = true;
    pulse.enable = true;
    alsa.enable = true;
    jack.enable = true;
    alsa.support32Bit = true;
  };
```
when use pipewire.package you wont have to rebuild every package that depends on pipewire

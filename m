From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia fails to build on unstable
Date: Wed, 17 Jun 2020 17:01:59 +0000
Message-ID: <90459.c645499013@nixpkgs.nixlore.dev>
In-Reply-To: <90459@nixpkgs.nixlore.dev>
References: <90459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90459#issuecomment-645499013
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a quick fix from user-side (`configuration.nix`), you can do:
```nix
{ ... }: {
  # ...

  nixpkgs = {
    overlays = [
      (self: super: {
        linuxPackages_latest = super.linuxPackages_latest.extend (self: super: {
          nvidia_x11 = super.nvidia_x11.overrideAttrs (attrs: {
            patches = [
              ./nvidia/conftest.patch
            ];
          });
        });
      })
    ];
  };
}
```
edit: there's a better snippet a few posts below

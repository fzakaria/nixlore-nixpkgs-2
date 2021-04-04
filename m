From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: attempt to fix flatpak-spawn --clear-env
Date: Sun, 04 Apr 2021 13:36:46 +0000
Message-ID: <116236.c813034638@nixpkgs.nixlore.dev>
In-Reply-To: <116236@nixpkgs.nixlore.dev>
References: <116236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116236#issuecomment-813034638
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I simplified my expression in accordance with the updates in this branch by using fetchpatch:

```configuration.nix
{
  nixpkgs.overlays = [
    (self: super: {
      flatpak = super.flatpak.overrideAttrs (old: {
        patches = (old.patches or [ ]) ++ [
          # https://github.com/NixOS/nixpkgs/pull/116236
          # Hardcode flatpak binary path for flatpak-spawn.
          # When calling the portal’s Spawn command with FLATPAK_SPAWN_FLAGS_CLEAR_ENV flag,
          # it will clear environment, including PATH, making the flatpak run fail.
          # https://github.com/flatpak/flatpak/pull/4174
          (super.fetchpatch {
            url =
              "https://github.com/flatpak/flatpak/commit/5283de04e8f32709939e4f8f4c1112032fe53fa9.patch";
            sha256 = "gOX/sGupAE7Yg3MVrMhFXzWHpFn+izVyjtkuPzIckuY=";
          })
        ];
      });
    })
  ];
}
```

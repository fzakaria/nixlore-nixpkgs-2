From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yubikey-agent can't find pinentry
Date: Thu, 11 Nov 2021 10:53:49 +0000
Message-ID: <145392.c966202793@nixpkgs.nixlore.dev>
In-Reply-To: <145392@nixpkgs.nixlore.dev>
References: <145392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145392#issuecomment-966202793
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinentry already approved the PR. 
A PR for an updated yubikey-agent is underway.

For anyone interested in testing this, here is the snipped I use in my configuration.nix to override the yubikey-agent version with the commit of the PR:

```
nixpkgs.overlays = [
      (self: super: {
      # use PR commit here to use new version of pinentry
      yubikey-agent = super.buildGoModule {
        inherit (super.yubikey-agent.drvAttrs)
        pname doCheck nativeBuildInputs buildInputs
        buildPhase installPhase postPatch subPackages postInstall;
        inherit (super.yubikey-agent) meta;
        version = "0.1.5+pr";
        src = super.fetchFromGitHub {
          owner = "FiloSottile";
          repo = "yubikey-agent";
          rev = "8190e59004113c1c5aee031ea37a4a5513900456";
          sha256 = "wV8SYaRQs7vH2qRkbACCmyu/ynQHGllyeLSQMHwUDxs==";
        };
        vendorSha256 = "gTZERpmX/1bXXqjK5jTirXBEo+LAvoBdHF7ugsc0HkE=";
      };
    })
  ];
```

and yes, it works ;-)

Edit 2021-11-13: Changed Rev and sha256 to reflect changes in Yubikey PR

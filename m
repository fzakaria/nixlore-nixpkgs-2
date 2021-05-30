From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixFlakes fails to build on aarch64-darwin
Date: Sun, 30 May 2021 15:25:39 +0000
Message-ID: <124814.c851016987@nixpkgs.nixlore.dev>
In-Reply-To: <124814@nixpkgs.nixlore.dev>
References: <124814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124814#issuecomment-851016987
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4wiw I'm testing now

```nix
let nixUnstableSrc = pkgs.fetchFromGitHub {
      owner = "NixOS";
      repo = "nix";
      rev = "b10256af51dfa929e8f916414d6f021dd45f2e1e";
      sha256 = "sha256:1r6d5y17v5v8mmjva82vgybvhg0s8024qns8irwnbnrbb5nxszgd";
    };
in {
  nixpkgs.overlays = [
    (
    self: super: {
      nixUnstable = super.nixUnstable.overrideAttrs (o: {
        src = nixUnstableSrc;
        patchPhase = "true";
        buildInputs = o.buildInputs ++ [ super.nlohmann_json ];
      });
      nix = super.nixUnstable.overrideAttrs (o: {
        src = nixUnstableSrc;
        patchPhase = "true";
        buildInputs = o.buildInputs ++ [ super.nlohmann_json ];
      });
    }
  )];
}
```

it worked for x86_64, trying now aarch64

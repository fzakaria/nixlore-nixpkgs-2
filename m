From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] to-html: init at 0.1.4
Date: Thu, 27 Jul 2023 20:35:08 +0000
Message-ID: <221364.c1654532157@nixpkgs.nixlore.dev>
In-Reply-To: <221364@nixpkgs.nixlore.dev>
References: <221364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221364#issuecomment-1654532157
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@icewind1991 I've use [`nix-init`](https://github.com/nix-community/nix-init) (`nix run nixpkgs#nix-init -- -u https://github.com/Aloso/to-html`) to generate the nix file for this program, here it is:
```nix
{ lib
, rustPlatform
, fetchFromGitHub
}:

rustPlatform.buildRustPackage rec {
  pname = "to-html";
  version = "0.1.4";

  src = fetchFromGitHub {
    owner = "Aloso";
    repo = "to-html";
    rev = "v${version}";
    hash = "sha256-zkTBjsMFhRz7lVRh8i+XkaJ/qWmTAMPnkH5aDhbHf8U=";
  };

  cargoHash = "sha256-hXc+lB3DKnRZkp1U5wW/vPKSZ0c1UknQCAxDfE7Eubg=";

  meta = with lib; {
    description = "Utilities for making the colo documentation";
    homepage = "https://github.com/Aloso/to-html";
    changelog = "https://github.com/Aloso/to-html/blob/${src.rev}/CHANGELOG.md";
    license = licenses.mit;
    maintainers = with maintainers; [ ];
  };
}
```
Can you compare and see if you're not missing anything? I quickly notice that you could add the `meta.changelog` attribute.

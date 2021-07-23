From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Package Request]: Image-roll: responsive image viewer
Date: Fri, 23 Jul 2021 20:01:36 +0000
Message-ID: <131232.c885883817@nixpkgs.nixlore.dev>
In-Reply-To: <131232@nixpkgs.nixlore.dev>
References: <131232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131232#issuecomment-885883817
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i did not like the program so i will not submit a pr 

you can use the below snippet by putting it into image-roll.nix and adding
```nix
nixpkgs.overlays = [
	(self: super: {
		image-roll = super.callPackage ./image-roll.nix { };
	})
];
environment.systemPackages = with pkgs; [ image-roll ];
```
to your config


```nix
{ lib, rustPlatform, fetchFromGitHub, gtk3, wrapGAppsHook, glib, pkg-config }:

rustPlatform.buildRustPackage rec {
  pname = "image-roll";
  version = "1.2.0";

  src = fetchFromGitHub {
    owner = "weclaw1";
    repo = pname;
    rev = version;
    sha256 = "1idv3k8fnxym5mps0zdni1xry8sglyzvlfiagf709l95ykassxxi";
  };

  cargoSha256 = "1pdrjiraiawxvkvjmn4v836xwz90l61syhyd0qr068wfzsdmns20";

  nativeBuildInputs = [ wrapGAppsHook glib pkg-config ];
  buildInputs = [ gtk3 ];

  meta = with lib; {
    description = "Image Roll - simple and fast GTK image viewer with basic image manipulation tools. Written in Rust.";
    homepage = "github.com/weclaw1/image-roll";
    license = licenses.mit;
    maintainers = with maintainers; [ ];
  };
}
```

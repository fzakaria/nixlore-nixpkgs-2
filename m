From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] termusic: 0.7.10 -> 0.7.11
Date: Thu, 10 Aug 2023 09:47:06 +0000
Message-ID: <247425.c1672906329@nixpkgs.nixlore.dev>
In-Reply-To: <247425@nixpkgs.nixlore.dev>
References: <247425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247425#issuecomment-1672906329
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure, will do in a minute.
> 
> What I don't really get is, what caused the `cargo-hash` to change?

I don't really know. Maybe someone doing rust might help here (@figsoda maybe?).

I tried [`nix-init`](https://github.com/nix-community/nix-init) on this project and I got this file. What is weird is that the `cargoHash` is not set.

```nix
rustPlatform.buildRustPackage rec {
  pname = "termusic";
  version = "0.7.11";

  src = fetchFromGitHub {
    owner = "tramhao";
    repo = "termusic";
    rev = "v${version}";
    hash = "sha256-ykOBXM/WF+zasAt+6mgY2aSFCpGaYcqk+YI7YLM3MWs=";
  };

  cargoHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";

  nativeBuildInputs = [
    pkg-config
    protobuf
    rustPlatform.bindgenHook
  ];

  buildInputs = [
    dbus
    glib
    gst_all_1.gstreamer
    openssl
    sqlite
  ] ++ lib.optionals stdenv.isDarwin [
    darwin.apple_sdk.frameworks.AppKit
    darwin.apple_sdk.frameworks.CoreAudio
    darwin.apple_sdk.frameworks.CoreGraphics
    darwin.apple_sdk.frameworks.Foundation
    darwin.apple_sdk.frameworks.IOKit
    darwin.apple_sdk.frameworks.Security
  ] ++ lib.optionals stdenv.isLinux [
    alsa-lib
  ];

  meta = with lib; {
    description = "Music Player TUI written in Rust";
    homepage = "https://github.com/tramhao/termusic";
    changelog = "https://github.com/tramhao/termusic/blob/${src.rev}/CHANGELOG.md";
    license = with licenses; [ gpl3Only mit ];
    maintainers = with maintainers; [ ];
  };
}
```

What you could do is to remove the `vendorHash` and add:

```nix
  cargoLock = {
    lockFile = ./Cargo.lock;
  };
```

I think it's the same in the end.

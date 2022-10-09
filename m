From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: 1.71.2.22258 -> 1.72.1.22284
Date: Sun, 09 Oct 2022 14:16:49 +0000
Message-ID: <194860.c1272552146@nixpkgs.nixlore.dev>
In-Reply-To: <194860@nixpkgs.nixlore.dev>
References: <194860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194860#issuecomment-1272552146
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 194860` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- vscodium
- vscodium-fhs

vscodium works as expected

override for configuration.nix
```nix

    # vscodium 1.72
    # https://github.com/NixOS/nixpkgs/pull/194860
    (vscodium.overrideAttrs (old: (
      let
        sha256 = {
          x86_64-linux = "1r7k20j51z0y967qm0fnajf1lwjsgxj81p0qh46hsy76q3d793wm";
          x86_64-darwin = "1s7k06sm7890bkim6h1vrywcia8fayvmpy1cchy5kvz2pks9y9pf";
          aarch64-linux = "0san532jc3f9k23dlccb4b3pf7b97jylzdvb8l9mq4a18s3rg5s2";
          aarch64-darwin = "1zzpjgvxam4pmp3wh8aj9cly46m74h93zn21ql7wy347cpzx4b05";
          armv7l-linux = "1phaaq4kg9cn1aq3jg9v1a98iwgvc31s6d0r5w3nzn2wmfbr4pjz";
        }.${system} or throwSystem;
        plat = {
          x86_64-linux = "linux-x64";
          x86_64-darwin = "darwin-x64";
          aarch64-linux = "linux-arm64";
          aarch64-darwin = "darwin-arm64";
          armv7l-linux = "linux-armhf";
        }.${system} or throwSystem;
        archive_fmt = if stdenv.isDarwin then "zip" else "tar.gz";
      in
      rec {
        version = "1.72.0.22279";
        src = fetchurl {
          url = "https://github.com/VSCodium/vscodium/releases/download/${version}/VSCodium-${plat}-${version}.${archive_fmt}";
          inherit sha256;
        };
      })))
```

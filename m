From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zerotierone fails to build
Date: Thu, 22 Sep 2022 22:09:35 +0000
Message-ID: <192056.c1255606462@nixpkgs.nixlore.dev>
In-Reply-To: <192056@nixpkgs.nixlore.dev>
References: <192056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192056#issuecomment-1255606462
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The checksum of `jwt` has been removed in https://github.com/zerotier/ZeroTierOne/commit/1300cf23c58bfa5c21c3b6fd587177dfb41e2d48 just before the release of 1.10.1. I think that's the culprit. To get around this, I set

```nix
{
  services.zerotierone = {
    enable = true;
    package = with pkgs; zerotierone.overrideAttrs (old: {
      cargoDeps = rustPlatform.importCargoLock {
        lockFile = fetchurl {
          url = "https://raw.githubusercontent.com/zerotier/ZeroTierOne/${old.version}/zeroidc/Cargo.lock";
          sha256 = "sha256-pn7t7udZ8A72WC9svaIrmqXMBiU2meFIXv/GRDPYloc=";
        };
        outputHashes = {
          "jwt-0.16.0" = "sha256-P5aJnNlcLe9sBtXZzfqHdRvxNfm6DPBcfcKOVeLZxcM=";
        };
      };
    });
  };
}
```

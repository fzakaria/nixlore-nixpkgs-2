From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.2.0 -> 1.3.1
Date: Tue, 30 Jun 2020 00:46:31 +0000
Message-ID: <91515.c651447868@nixpkgs.nixlore.dev>
In-Reply-To: <91515@nixpkgs.nixlore.dev>
References: <91515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91515#issuecomment-651447868
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it happens because [unicode filenames](https://github.com/microsoft/onnxruntime/tree/v1.3.1/winml/test/collateral/models/UnicodePath/%E3%81%93%E3%82%93%E3%81%AB%E3%81%A1%E3%81%AF%20ma%C3%A7%C3%A3) yield a different hash on darwin https://github.com/NixOS/nix/issues/847
I think you can either:

1. Specify the other hash for darwin:
   ```diff
   --- c/pkgs/development/libraries/onnxruntime/default.nix
   +++ i/pkgs/development/libraries/onnxruntime/default.nix
   @@ -10,7 +10,10 @@ stdenv.mkDerivation rec {
        owner = "microsoft";
        repo = "onnxruntime";
        rev = "v${version}";
   -    sha256 = "03c5h5pp67a51blc26kw08piax81116jp7l2illzrsnx0580m6ri";
   +    sha256 =
   +      if stdenv.isDarwin
   +      then "…"
   +      else "…";
        # TODO: use nix-versions of grpc, onnx, eigen, googletest, etc.
        # submodules increase src size and compile times significantly
        # not currently feasible due to how integrated cmake build is with git
   ```
2. Remove the offending files, so `fetchFromGitHub` yields the same hash:
   ```diff
   --- c/pkgs/development/libraries/onnxruntime/default.nix
   +++ i/pkgs/development/libraries/onnxruntime/default.nix
   @@ -15,6 +15,11 @@ stdenv.mkDerivation rec {
        # submodules increase src size and compile times significantly
        # not currently feasible due to how integrated cmake build is with git
        fetchSubmodules = true;
   +    # Remove unicode file names which leads to different checksums on HFS+
   +    # vs. other filesystems because of unicode normalisation.
   +    postFetch = ''
   +      rm -rf winml/test/collateral/models/UnicodePath/
   +    '';
      };

      # TODO: build server, and move .so's to lib output
   ```

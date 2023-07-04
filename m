From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Tue, 04 Jul 2023 01:07:20 +0000
Message-ID: <188086.c1619317049@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#issuecomment-1619317049
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointers! I got your config to work and then simplified it as best I could.
Here's what I came up with:
```nix
xdg.configFile =
  let
    # curl -Lo /dev/null -w '%{url_effective}\n' 'https://clients2.google.com/service/update2/crx?response=redirect&prodversion=49.0&acceptformat=crx3&x=id%3D''EXT_ID_GOES_HERE''%26installsource%3Dondemand%26uc'
    extensions = {
      ublock-origin = {
        id = "cjpalhdlnbpafiamejdnhcphjbkeiagm";
        version = "1.50.0";
        crx = builtins.fetchurl {
          url = "https://clients2.googleusercontent.com/crx/blobs/Acy1k0bji9dmQ6mf2st7m_vSeFPVme-ZMA2RKhRDCN25JxWdYu9f1PoKp7IAjGGq6IVdaUTLSrGU2ZZLDsNmCISWEMJzbUwe0dCxzeXpE9G12GJtHFSw4ADGUprlFB9UVmwhW9yM9Y1cBWPP3Dcmkak/extension_1_50_0_0.crx";
          sha256 = "sha256:08hq8blbmqz3kfs0mbhfpy8hkdwp0rvqi7aj8pgln76pmzfrd4q6";
        };
      };
    };

    mkExtensionConfig = name: { id, version, crx }: lib.nameValuePair "chromium/External Extensions/${id}.json" {
      text = builtins.toJSON {
        external_crx = crx;
        external_version = version;
      };
    };
  in lib.mapAttrs' mkExtensionConfig extensions;
```
Not sure how long lived the blob URLs are, but it doesn't matter much to me since it'll be cached in the Nix store.

@michaeladler's config inlined so it's copy-pastable
```nix
xdg.configFile = with lib;
  let
      go-crx3 = pkgs.callPackage go-crx3-drv {};
      go-crx3-drv = { buildGo119Module, fetchFromGitHub, lib }:
      buildGo119Module {
        pname = "go-crx3";
        version = "unstable-2022-11-14";

        src = fetchFromGitHub {
          owner = "mmadfox";
          repo = "go-crx3";
          rev = "b26a1a153fb1cf57d4758cd34855558a246e204d";
          sha256 = "056jk8l8457siwgh9q2zxllpzivx2fbz1jfjyy38zbcb6brcjg0a";
        };

        vendorSha256 = "sha256-uJFELBJy5lLmwvZizcIpgo6HcugX4jMIGN4d9NrAsVA=";

        doCheck = false;

        meta = with lib; {
          homepage = "https://github.com/mmadfox/go-crx3";
          description = "Chrome browser extension tools. Provides a set of tools packing, unpacking, zip, unzip, download, etc.";
          platforms = platforms.all;
          license = licenses.asl20;
        };
      };

    chromium-vimium = pkgs.callPackage chromium-vimium-drv {};
    chromium-vimium-drv = { stdenv, lib, fetchurl, pkgs }:
      stdenv.mkDerivation rec {
        pname = "chromium-vimium";
        version = "1.67.6";

        src = fetchurl {
          url = "https://github.com/philc/vimium/archive/refs/tags/v${version}.zip";
          sha256 = "1av4qcfw6shz3pbl4s625avbrynwpli3hbrlmf6jylndy98jkmwg";
        };

        nativeBuildInputs = with pkgs; [ unzip go-crx3 ];

        phases = [ "unpackPhase" "buildPhase" "installPhase" ];

        unpackPhase = ''
          unzip $src
        '';

        buildPhase = ''
          mv vimium-* vimium
          rm -rf "vimium/tests" "vimium/test_harnesses"
          crx3 pack vimium -o ${pname}.crx
        '';

        installPhase = ''
          mkdir -p $out/share/${pname}
          CRX_TARGET=$out/share/${pname}/${pname}.crx
          cp *.crx $CRX_TARGET
          cat <<EOF > $out/share/${pname}/$(crx3 id $CRX_TARGET).json
          {
            "external_crx": "$CRX_TARGET",
            "external_version": "${version}"
          }
          EOF
        '';

        meta = with lib; {
          homepage = "https://github.com/philc/vimium";
          description = "The hacker's browser";
          platforms = platforms.all;
          license = licenses.mit;
        };
      };

    extensionJson = extensionPkg:
      let
        allFiles = builtins.readDir "${extensionPkg}/share/${extensionPkg.pname}";
        fname = with builtins; head (attrNames (lib.filterAttrs (k: v: lib.hasSuffix "json" k) allFiles));
      in
      {
        name = "chromium/External Extensions/${fname}";
        value.source = "${extensionPkg}/share/${extensionPkg.pname}/${fname}";
      };

    myExtensions = with pkgs; [
      chromium-vimium
    ];
  in
  listToAttrs (map extensionJson myExtensions);
```

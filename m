From: "tecosaur" <tecosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_memos_0.13.2_=E2=86=92_0.22.5?=
Date: Mon, 27 Jan 2025 17:42:11 +0000
Message-ID: <257131.c2616485745@nixpkgs.nixlore.dev>
In-Reply-To: <257131@nixpkgs.nixlore.dev>
References: <257131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257131#issuecomment-2616485745
X-GitHub-Login: tecosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to do a little work on this, feel free to use it as a starting point:

memos.nix (incomplete)
```nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  buildGoModule,
  buf,
  cacert,
  grpc-gateway,
  protoc-gen-go,
  protoc-gen-go-grpc,
  protoc-gen-validate,
  pnpm,
  nodejs,
  makeWrapper,
  pkgs
}:

let
  version = "0.23.1";
  src = fetchFromGitHub {
    owner = "usememos";
    repo = "memos";
    rev = "v${version}";
    hash = "sha256-/3Ic7iFz1ADqc86WEAPCgjSZ6tHjP+fB3b15HlDx5jw=";
  };
  goModulesHash = "sha256-gx17dP67HX7Tx3Gq+kEu9xCYkfs/rGpqLFiKT7cKlrc=";

  buildMemosProtocGen =
    name:
    buildGoModule {
      pname = "protoc-gen-${name}";
      inherit version;

      src = src;

      proxyVendor = true;
      vendorHash = goModulesHash;

      buildPhase = ''
        go install internal/protoc/protoc-gen-${name}/main.go
      '';

      postInstall = ''
        mv $out/bin/main $out/bin/protoc-gen-${name}
      '';
    };

  generateProtobufCode =
    {
      pname,
      nativeBuildInputs ? [ ],
      bufArgs ? "",
      workDir ? ".",
      outputPath,
      hash,
    }:
    stdenv.mkDerivation {
      name = "${pname}-buf-generated";
      inherit src;

      nativeBuildInputs = nativeBuildInputs ++ [
        buf
        cacert
      ];

      buildPhase = ''
        cd ${workDir}/proto
        sed -i 's|remote: buf.build/\w\+/|local: |' buf.gen.yaml
        sed -i 's|module: buf.build/\w\+/|module: |' buf.gen.yaml
        HOME=$TMPDIR buf generate ${bufArgs}
      '';

      installPhase = ''
        cp -r ${outputPath} $out
      '';

      outputHashMode = "recursive";
      outputHashAlgo = "sha256";
      outputHash = hash;
    };

  protobufGenerated = generateProtobufCode {
    pname = "memos";
    nativeBuildInputs = [
      grpc-gateway
      protoc-gen-go
      protoc-gen-go-grpc
      protoc-gen-validate
    ];
    outputPath = "gen";
    hash = "sha256-kRf11PNn7LtVFjG3NYUtPEJtLNbnxfzR4B69US07B3k=";
  };

  frontend = stdenv.mkDerivation (finalAttrs: {
    pname = "memos-web";
    inherit version src;
    pnpmDeps = pnpm.fetchDeps {
      inherit (finalAttrs) pname version src;
      sourceRoot = "${finalAttrs.src.name}/web";
      hash = "sha256-4unoY8lPaX9sZAJEBICpxSddwLV8liK1tbamB2ulvew=";
    };
    pnpmRoot = "web";
    nativeBuildInputs = with pkgs; [ nodejs pnpm.configHook ];
    buildPhase = ''
      runHook preBuild
      pnpm build
      runHook postBuild
    '';
    installPhase = ''
      runHook preInstall
      cp -r dist $out
      runHook postInstall
    '';
  });
in buildGoModule rec {
  pname = "memos";
  inherit version src;

  doCheck = false;
  proxyVendor = true;
  vendorHash = goModulesHash;

  prePatch = ''
    rm -rf server/router/frontend/dist
    cp -r ${frontend} server/router/frontend/dist
  '';

  preBuild = ''
  mkdir -p pkg/grpc
  cp -r ${protobufGenerated}/grpc/github.com/usememos/memos/pkg/grpc/* pkg/grpc
  mkdir -p openapi/v2/memos
  cp -r ${protobufGenerated}/grpc/memos/ openapi/v2/memos
  '';

  installPhase = ''
    mkdir -p $out/bin
    install -Dm755 $GOPATH/bin/zitadel $out/bin/
  '';
}
```
@knoopx might have something to add here too, based on https://github.com/knoopx/nix/blob/61c4000d09994427e26ee3a476822cf072126290/pkgs/theming/mkStylixMemosPkg.nix

From: "christian-marie" <christian-marie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Latest google terraform provider versions don't build?
Date: Fri, 21 Aug 2020 03:29:39 +0000
Message-ID: <95886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95886
X-GitHub-Login: christian-marie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to build the latest google terraform provider by overriding the existing versions, here is a shell.nix reproducing the error I'm hitting:
```
{ pkgs ? import <nixpkgs> {} }:
let 
  new_google = pkgs.terraform-providers.google.overrideAttrs (old: rec {
    inherit (old) owner repo;
    name = "${repo}-${version}";
    version = "3.35.0";
    rev = "v3.35.0";
    sha256 = "1qwkckprv708qp5p0dklhpcnawaccllbixjln1sl0dhjk2qr45w4";
    src = pkgs.fetchFromGitHub { inherit owner repo rev sha256; };
  });
in
  pkgs.mkShell {
    buildInputs = [ new_google ];
  }
```
```
$ nix-shell
these derivations will be built:
  /nix/store/a7c6f97bxjqiqp40xw9kmr4b4zg7m2wa-terraform-provider-google-3.35.0.drv
building '/nix/store/a7c6f97bxjqiqp40xw9kmr4b4zg7m2wa-terraform-provider-google-3.35.0.drv'...
unpacking sources
unpacking source archive /nix/store/lfj13cgq9kbv2f1kcmbd6pv9lchmrli9-source
source root is source
patching sources
configuring
building
go: inconsistent vendoring in /private/var/folders/kz/8sv89dl97sx811td5nr_lh28bx37d1/T/nix-build-terraform-provider-google-3.35.0.drv-0/source:
        cloud.google.com/go/bigtable@v1.5.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/apparentlymart/go-cidr@v1.0.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/client9/misspell@v0.3.4: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/davecgh/go-spew@v1.1.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/dnaeon/go-vcr@v1.0.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/dustinkirkland/golang-petname@v0.0.0-20170921220637-d3c2ba80e75e: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/gammazero/deque@v0.0.0-20180920172122-f6adf94963e4: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/gammazero/workerpool@v0.0.0-20181230203049-86a96b5d5d92: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/gogo/protobuf@v1.2.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/golangci/golangci-lint@v1.18.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/hashicorp/errwrap@v1.0.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/hashicorp/go-cleanhttp@v0.5.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/hashicorp/go-multierror@v1.0.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/hashicorp/go-version@v1.2.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/hashicorp/terraform-plugin-sdk@v1.11.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/mitchellh/hashstructure@v1.0.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/sirupsen/logrus@v1.2.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/stoewer/go-strcase@v1.0.2: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/terraform-providers/terraform-provider-random@v0.0.0-20190925200408-30dac3233094: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        golang.org/x/net@v0.0.0-20200625001655-4c5254603344: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        golang.org/x/oauth2@v0.0.0-20200107190931-bf48bf16ab8d: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        google.golang.org/api@v0.29.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt

run 'go mod vendor' to sync, or use -mod=mod or -mod=readonly to ignore the vendor directory
builder for '/nix/store/a7c6f97bxjqiqp40xw9kmr4b4zg7m2wa-terraform-provider-google-3.35.0.drv' failed with exit code 1
error: build of '/nix/store/a7c6f97bxjqiqp40xw9kmr4b4zg7m2wa-terraform-provider-google-3.35.0.drv' failed
```
Is this possibly because the vendor/ directory was removed? https://github.com/hashicorp/terraform-provider-google/commit/8bf122fb6996859297a563fc4c95ceed0c85a307

I noticed this override: https://github.com/NixOS/nixpkgs/blob/3cece2b33b43ad2766b25053ed43d8fc8eca914a/pkgs/applications/networking/cluster/terraform-providers/default.nix#L23

I'm looking for any way to build a more recent google terraform provider. Ideas?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95886

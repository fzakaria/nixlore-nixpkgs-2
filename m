From: "karnawhat" <karnawhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build latest version of pprof
Date: Mon, 20 Sep 2021 15:11:13 +0000
Message-ID: <138185.c923017964@nixpkgs.nixlore.dev>
In-Reply-To: <138185@nixpkgs.nixlore.dev>
References: <138185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138185#issuecomment-923017964
X-GitHub-Login: karnawhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @vcunat, I suspect that it has something to do with certain build instructions preventing cgo/SWIG from being detected when building the package. In fact, I tried compiling with both (and associated flags) to see if that would resolve the issue, but it didn't work (and yes, I checked that they were included in the PATH).

Digging deeper, I was curious as to how `buildGoPackage` is building packages, and thanks to documentation, found that it is [no longer the recommended](https://nixos.org/manual/nixpkgs/stable/#sec-language-go) method for building `go` packages. It is now deprecated in favor of `buildGoModule`. Rather than specifying the dependencies and associated `sha256` in a `deps.nix` file, the `buildGoModule` has an intermediate step which automatically fetches and builds an (intermediate) derivation of all the dependencies the main package requires, and uses that to build the final binary. By chance, using this function resolved the issue.

I still do not understand why the original error is occurring when using `buildGoPackage`, but that probably does not matter now. I will open a PR with the fix (reproduced below for completeness):

```nix
# pprof/default.nix
{ lib, buildGoModule, fetchgit }:

buildGoModule rec {
  pname = "pprof-unstable";
  version = "2021-08-27";
  rev = "02619b876842e0d0afb5e5580d3a374dad740edb";

  src = fetchgit {
    inherit rev;
    url = "git://github.com/google/pprof";
    sha256 = "0j9y1a8hcbmd6rk0lmlqlxyzbnn9a0qnfh3g78cyip3wk9z47p0d";
  };

  # intermediate fetcher derivation
  vendorSha256 = "0yl8y3m2ia3cwxhmg1km8358a0225khimv6hcvras8r2glm69h3f";
  runVend = false;

  meta = with lib; {
    description = "A tool for visualization and analysis of profiling data";
    homepage = "https://github.com/google/pprof";
    license = licenses.asl20;
    longDescription = ''
      pprof reads a collection of profiling samples in profile.proto format
      and generates reports to visualize and help analyze the data. It can
      generate both text and graphical reports (through the use of the dot
      visualization package).

      profile.proto is a protocol buffer that describes a set of callstacks
      and symbolization information. A common usage is to represent a set of
      sampled callstacks from statistical profiling. The format is described
      on the proto/profile.proto file. For details on protocol buffers, see
      https://developers.google.com/protocol-buffers

      Profiles can be read from a local file, or over http. Multiple profiles
      of the same type can be aggregated or compared.

      If the profile samples contain machine addresses, pprof can symbolize
      them through the use of the native binutils tools (addr2line and nm).

      This is not an official Google product.
    '';
  };
}
```

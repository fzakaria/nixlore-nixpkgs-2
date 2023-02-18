From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGraalvmNativeImage: allow overriding attributes
Date: Sat, 18 Feb 2023 09:10:59 +0000
Message-ID: <216855.c1435527896@nixpkgs.nixlore.dev>
In-Reply-To: <216855@nixpkgs.nixlore.dev>
References: <216855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216855#issuecomment-1435527896
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fix, but it doesn't seem to work:
```nix
{ pkgs ? import /home/jakubgs/work/nixpkgs { } }:

pkgs.zprint.overrideAttrs (old: rec {
  inherit (old) pname;
  version = "1.2.4";
  src = pkgs.fetchurl {
    url = "https://github.com/kkinnear/${pname}/releases/download/${version}/${pname}-filter-${version}";
    sha256 = "sha256-PWdR5jqyzvTk9HoxqDldwtZNik34dmebBtZZ5vtva4A=";
  };
})
```
```
~/work/nixpkgs PR-216855*
 > nix-build zprint_1.2.4_override.nix
/nix/store/w76qf33scn7yf9dadmp1pck4cj3x8qss-zprint-1.2.4

~/work/nixpkgs PR-216855*
 > /nix/store/w76qf33scn7yf9dadmp1pck4cj3x8qss-zprint-1.2.4/bin/zprint --version
zprint-1.2.5
```
I believe the issue is in the `jar ? args.src` part. Because if I look at the input derivation:
```
 > nix show-derivation /nix/store/gzrpcjkykvp9pdsysflvf55rh9lcrmjg-zprint-1.2.4 | grep 1.2.5
      "/nix/store/8094v9qvrxzhd366li739vi275qs6kqk-zprint-filter-1.2.5.drv": [
      "nativeImageBuildArgs": "-jar /nix/store/b61ykgm8rzz6w47r5h0w9blr6yn11q6d-zprint-filter-1.2.5  -H:Name=zprint --verbose --no-server -H:EnableURLProtocols=https,http -H:+ReportExceptionStackTraces --report-unsupported-elements-at-runtime --initialize-at-build-time --no-fallback -J-Xmx6g",

```
We can see the wrong JAR is still being used.

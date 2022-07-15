From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: add mips64el bootstrap-files
Date: Fri, 15 Jul 2022 22:56:39 +0000
Message-ID: <180223.c1186008580@nixpkgs.nixlore.dev>
In-Reply-To: <180223@nixpkgs.nixlore.dev>
References: <180223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180223#issuecomment-1186008580
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A few small fixes are needed for non-cross builds of the latest nix on mips

Specifically: mips64el can build its own `nix` binary with this PR plus #181160, #181654, and #161159 using the following command:
```
nix-build - <<\EOF
with import <nixpkgs> { }; nix.override {

 # aws-sdk-cpp broke on mips sometime in the past three months
 withAWS = false;

 # nlohmann_json tests broke on mips sometime in the past three months
 nlohmann_json = nlohmann_json.overrideAttrs (_: { doCheck=false; });

 # to avoid having to build all of Rust
 enableDocumentation = false;

}
EOF
```

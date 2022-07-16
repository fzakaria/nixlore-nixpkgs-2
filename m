From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: add mips64el bootstrap-files
Date: Sat, 16 Jul 2022 08:41:43 +0000
Message-ID: <180223.c1186121836@nixpkgs.nixlore.dev>
In-Reply-To: <180223@nixpkgs.nixlore.dev>
References: <180223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180223#issuecomment-1186121836
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @lovesegfault, I was able to verify with the commands below.

This PR is ready to merge.  Nixpkgs is now capable of bootstrapping itself on a fifth architecture.
```
git fetch https://github.com/NixOS/nixpkgs/ pull/180223/head
git checkout FETCH_HEAD

git fetch https://github.com/NixOS/nixpkgs/ pull/181160/head && git cherry-pick FETCH_HEAD
git fetch https://github.com/NixOS/nixpkgs/ pull/181654/head && git cherry-pick FETCH_HEAD
git fetch https://github.com/NixOS/nixpkgs/ pull/161159/head && git cherry-pick FETCH_HEAD

nix build -L $(nix-instantiate - <<\EOF
with import <nixpkgs> { }; nix.override {

 # aws-sdk-cpp broke on mips sometime in the past three months
 withAWS = false;

 # nlohmann_json tests broke on mips sometime in the past three months
 nlohmann_json = nlohmann_json.overrideAttrs (_: { doCheck=false; });

 # to avoid having to build all of Rust
 enableDocumentation = false;

}
EOF
)
```

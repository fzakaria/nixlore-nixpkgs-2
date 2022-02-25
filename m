From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: building package with bazel and clang fails due to C++ headers not found
Date: Fri, 25 Feb 2022 14:51:12 +0000
Message-ID: <150655.c1050919804@nixpkgs.nixlore.dev>
In-Reply-To: <150655@nixpkgs.nixlore.dev>
References: <150655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150655#issuecomment-1050919804
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've ran into this issue and found following workaround for passing C++ headers to Bazel builds: I've [added](https://github.com/YorikSar/dotfiles/commit/777782aed8d72fcaecac175243c12d059cb163eb) `BAZEL_CXXOPTS` to --repo_env flag in my global `.bazelrc` in `home-manager` config:
```
  home.file.".bazelrc".text = ''
    build --repo_env=BAZEL_CXXOPTS="-I${pkgs.libcxx.dev}/include/c++/v1"
  '';
```
You can achieve similar result without `home-manager` like this:
```
% nix build nixpkgs#libcxx
% export BAZEL_CXXOPTS="-I$(nix path-info nixpkgs#libcxx.dev)/include/c++/v1"
```
before running bazel, or like this:
```
% nix build nixpkgs#libcxx
% echo "build --repo_env=BAZEL_CXXOPTS=\"-I$(nix path-info nixpkgs#libcxx.dev)/include/c++/v1\"" >> ~/.bazelrc
```
to add it to `~/.bazelrc`.

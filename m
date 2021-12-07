From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] python3Packages.colcon-common-extensions: init at 0.2.1
Date: Tue, 07 Dec 2021 01:30:05 +0000
Message-ID: <149113.c987484692@nixpkgs.nixlore.dev>
In-Reply-To: <149113@nixpkgs.nixlore.dev>
References: <149113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149113#issuecomment-987484692
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use `fetchFromGitHub` instead of `fetchGit`, you can easily compute this with:
```ShellSession
$ nix run nixpkgs#nix-prefetch-github -- --nix colcon colcon-cmake
let
  pkgs = import <nixpkgs> {};
in
  pkgs.fetchFromGitHub {
    owner = "colcon";
    repo = "colcon-cmake";
    rev = "511712c01b21c87a5cd428ccb1bbc9928e079dd7";
    sha256 = "4ugfhDVfRt6sp25ryz1xhzAjZobVf/JOnmyQCAVkrmY=";
    fetchSubmodules = true;
  }
```
disabling fetching of submodules can be done with the option `--no-fetch-submodules`

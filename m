From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa updates trigger too many Darwin rebuilds
Date: Sat, 01 Jan 2022 13:12:04 +0000
Message-ID: <152910.c1003557168@nixpkgs.nixlore.dev>
In-Reply-To: <152910@nixpkgs.nixlore.dev>
References: <152910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152910#issuecomment-1003557168
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer what does `On macOS, libglvnd is not supported` mean? I looked though the Git history and you didn't document this in https://github.com/NixOS/nixpkgs/commit/0121da2af1220a059732f00606d778339caf3e6b or https://github.com/NixOS/nixpkgs/pull/62715 (that code was later extracted into `stubs.nix`: https://github.com/NixOS/nixpkgs/commit/3c45b0c00a375c7b5b768cb5a6e6ddea2c88c67f).

It looks like `libglvnd` does at least build on Darwin, e.g.: https://github.com/NixOS/nixpkgs/commit/fb5bd7256dee9b6d5b2a5e28a2d139e458e11783 and ef13a2129b59d21410ea04a5fc2e9e26559aa43a. I have no idea if the dispatching works but I'd assume that at least the headers should be usable on Darwin.

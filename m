From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.21.0+k3s1 -> 1.21.2+k3s1
Date: Mon, 12 Jul 2021 17:59:38 +0000
Message-ID: <130025.c878479184@nixpkgs.nixlore.dev>
In-Reply-To: <130025@nixpkgs.nixlore.dev>
References: <130025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130025#issuecomment-878479184
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130025` at 5494ab9f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- k3s

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/cluster/k3s/default.nix:259:3:
```
    |
259 |   buildInputs = [
    |   ^
```
- warning: unused-argument

Unused argument: `git`.
Near pkgs/applications/networking/cluster/k3s/default.nix:10:3:
```
   |
10 | , git
   |   ^
```

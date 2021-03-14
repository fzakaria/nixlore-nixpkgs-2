From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openiscsi: 2.1.3 -> 2.1.4
Date: Sun, 14 Mar 2021 15:25:27 +0000
Message-ID: <116322.c798926466@nixpkgs.nixlore.dev>
In-Reply-To: <116322@nixpkgs.nixlore.dev>
References: <116322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116322#issuecomment-798926466
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116322` at 331ee77d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- openiscsi <https://gist.github.com/0aadc7ef336aa249f8ba881a431f4218>

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/os-specific/linux/open-iscsi/default.nix:10:3:
```
   |
10 |   buildInputs = [ kmod open-isns.lib openssl systemd util-linux ];
   |   ^
```

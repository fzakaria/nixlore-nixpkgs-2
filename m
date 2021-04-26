From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsocket: init at 1.4.29
Date: Mon, 26 Apr 2021 07:28:56 +0000
Message-ID: <120695.c826581951@nixpkgs.nixlore.dev>
In-Reply-To: <120695@nixpkgs.nixlore.dev>
References: <120695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120695#issuecomment-826581951
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120695` at f3ab4109 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gsocket

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

autoreconfHook is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/networking/gsocket/default.nix:14:3:
```
   |
14 |   buildInputs = [ autoreconfHook openssl ];
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/gsocket/default.nix:17:3:
```
   |
17 |   meta = with lib; {
   |   ^
```

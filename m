From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] prosody: 0.11.9 -> 0.11.10
Date: Fri, 06 Aug 2021 15:49:53 +0000
Message-ID: <132898.c894351221@nixpkgs.nixlore.dev>
In-Reply-To: <132898@nixpkgs.nixlore.dev>
References: <132898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132898#issuecomment-894351221
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132898` at bcf6e43b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- prosody

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/xmpp/prosody/default.nix:44:3:
```
   |
44 |   buildInputs = [
   |   ^
```

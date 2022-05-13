From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: fix build
Date: Fri, 13 May 2022 14:49:34 +0000
Message-ID: <172801.rc872484394@nixpkgs.nixlore.dev>
In-Reply-To: <172801.rc872149741@nixpkgs.nixlore.dev>
References: <172801@nixpkgs.nixlore.dev> <172801.rc872149741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172801#discussion_r872484394
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -119,6 +119,7 @@ let
>      # NOTE: this is a stub package to fetch npm dependencies for
>      # ../../applications/video/epgstation
>      epgstation = super."epgstation-../../applications/video/epgstation".override (drv: {
> +      nativeBuildInputs = [ self.node-pre-gyp self.node-gyp-build ];

I am going to say that I am not 100% sure right now, but looking at the other derivations in the same file, most (all?) of them put `node-pre-gyp` and `node-gyp-build` to `buildInputs`. So I think it is safer to leave it there.

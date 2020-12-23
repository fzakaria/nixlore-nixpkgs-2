From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gitui: 0.10.1 -> 0.11.0
Date: Wed, 23 Dec 2020 12:09:45 +0000
Message-ID: <107401.rc547928021@nixpkgs.nixlore.dev>
In-Reply-To: <107401.rc547439185@nixpkgs.nixlore.dev>
References: <107401@nixpkgs.nixlore.dev> <107401.rc547439185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107401#discussion_r547928021
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/default.nix b/pkgs/applications/version-management/git-and-tools/default.nix
> @@ -201,6 +201,7 @@ let
>  
>    gitui = callPackage ./gitui {
>      inherit (darwin.apple_sdk.frameworks) Security AppKit;
> +    inherit (pkgs) openssl perl;

Here is the dependency tree with `openssl-sys`

>>>
gitui v0.11.0 (...)
├── asyncgit v0.11.0 (...)
│   ├── git2 v0.13.12
│   │   ├── libgit2-sys v0.12.14+1.1.0
│   │   │   ├── libssh2-sys v0.2.20
│   │   │   │   └── openssl-sys v0.9.58
│   │   │   └── openssl-sys v0.9.58 (*)
│   │   ├── openssl-sys v0.9.58 (*)
>>>

From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Tue, 24 Oct 2023 21:25:42 +0000
Message-ID: <257525.rc1370831846@nixpkgs.nixlore.dev>
In-Reply-To: <257525.rc1370827385@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.rc1370827385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1370831846
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/clevis/default.nix b/pkgs/tools/security/clevis/default.nix
> @@ -29,6 +30,8 @@ stdenv.mkDerivation rec {
>      hash = "sha256-3J3ti/jRiv+p3eVvJD7u0ko28rPd8Gte0mCJaVaqyOs=";
>    };
>  
> +  patches = [ ./tang-timeout.patch ];

The default timeout for tang is 300s, the patch reduces it to 10s for fallback on interactive unlocking. I can open a PR and pull the patch from the PR if needed.

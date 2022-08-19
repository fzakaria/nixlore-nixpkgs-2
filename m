From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: assorted build cleanups
Date: Fri, 19 Aug 2022 18:07:26 +0000
Message-ID: <187252.rc950449108@nixpkgs.nixlore.dev>
In-Reply-To: <187252.rc949063892@nixpkgs.nixlore.dev>
References: <187252@nixpkgs.nixlore.dev> <187252.rc949063892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187252#discussion_r950449108
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -114,10 +114,6 @@ let
>          ++ optional (lib.versionAtLeast version "5.2" && lib.versionOlder version "5.4") ./gen-kheaders-metadata.patch;
>  
>        prePatch = ''

Let's not change the established semantics of what is basically out of scope of the changes. This implementation has a lot of baggage from being really ancient.

If you believe it should be done, you're invited to open a new PR aimed at cleaning up the nits from the derivation.

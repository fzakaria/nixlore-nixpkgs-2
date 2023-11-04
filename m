From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: expunge functions from platforms
Date: Sat, 04 Nov 2023 02:13:36 +0000
Message-ID: <238331.rc1382318087@nixpkgs.nixlore.dev>
In-Reply-To: <238331.rc1381404172@nixpkgs.nixlore.dev>
References: <238331@nixpkgs.nixlore.dev> <238331.rc1381404172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238331#discussion_r1382318087
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -34,6 +84,8 @@ rec {
>    */
>    flakeExposed = import ./flake-systems.nix { };
>  
> +  inherit canExecute emulatorAvailable emulator;

They need to be in the `let` block so they can be referenced by the placeholders.

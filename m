From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Fix compilation on aarch64-darwin
Date: Tue, 30 Nov 2021 14:13:08 +0000
Message-ID: <137512.rc759317169@nixpkgs.nixlore.dev>
In-Reply-To: <137512.rc759309686@nixpkgs.nixlore.dev>
References: <137512@nixpkgs.nixlore.dev> <137512.rc759309686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137512#discussion_r759317169
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -5,6 +5,7 @@
>    lcms2,
>    installShellFiles,
>    dbus,
> +  darwin,

`darwin.apple_sdk.frameworks.UserNotifications` does not exit in sdk 10, and x86_64-darwin use sdk 10.

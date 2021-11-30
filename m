From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Fix compilation on aarch64-darwin
Date: Tue, 30 Nov 2021 14:04:52 +0000
Message-ID: <137512.rc759309686@nixpkgs.nixlore.dev>
In-Reply-To: <137512.patch.981685745887@nixpkgs.nixlore.dev>
References: <137512@nixpkgs.nixlore.dev> <137512.patch.981685745887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137512#discussion_r759309686
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -5,6 +5,7 @@
>    lcms2,
>    installShellFiles,
>    dbus,
> +  darwin,

Most packages have UserNotifications as input, which defaults to null, and in the all-packages.nix the test if available is done. Any reason to not do that here?

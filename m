From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinny-desktop: init at 2.1.1
Date: Sat, 06 Aug 2022 17:17:50 +0000
Message-ID: <185427.rc939552672@nixpkgs.nixlore.dev>
In-Reply-To: <185427.patch.712af312579d@nixpkgs.nixlore.dev>
References: <185427@nixpkgs.nixlore.dev> <185427.patch.712af312579d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185427#discussion_r939552672
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix b/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +, dpkg
> +, fetchurl
> +, autoPatchelfHook
> +, openssl
> +, gnused
> +, webkitgtk
> +, makeWrapper
> +, disableCompositing ? false # https://bugs.webkit.org/show_bug.cgi?id=180739

IMO this shouldn't be an option. A user could utilize `postFixup` to regenerate wrapper if he chooses to do so because having an NVIDIA card with proprietary drivers is a niche case. 

However, I would really like to hear a second opinion on this.

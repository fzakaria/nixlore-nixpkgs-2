From: "pjjw" <pjjw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alsaLib: fix build under musl-libc
Date: Fri, 22 Jan 2021 00:57:09 +0000
Message-ID: <110413.rc562299342@nixpkgs.nixlore.dev>
In-Reply-To: <110413.rc562283571@nixpkgs.nixlore.dev>
References: <110413@nixpkgs.nixlore.dev> <110413.rc562283571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110413#discussion_r562299342
X-GitHub-Login: pjjw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/alsa-lib/default.nix b/pkgs/os-specific/linux/alsa-lib/default.nix
> @@ -11,6 +11,12 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      ./alsa-plugin-conf-multilib.patch
> +    (fetchpatch {
> +      # plucked from upstream master, delete in next release

fair point! added an additional comment about the patch's purpose. PTAL

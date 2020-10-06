From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] firefox: enable pipewire+webrtc for wayland users
Date: Tue, 06 Oct 2020 07:38:11 +0000
Message-ID: <99692.rc500066350@nixpkgs.nixlore.dev>
In-Reply-To: <99692.rc500011486@nixpkgs.nixlore.dev>
References: <99692@nixpkgs.nixlore.dev> <99692.rc500011486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99692#discussion_r500066350
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -94,6 +94,11 @@ stdenv.mkDerivation ({
>  
>    patches = [
>      ./env_var_for_system_dir.patch
> +    (fetchpatch {

We should have less conditional patches as that makes it harder to have silent breakage. Usually those features should only be disabled via the build system and not via conditional patches.

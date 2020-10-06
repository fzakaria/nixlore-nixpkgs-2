From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] firefox: enable pipewire+webrtc for wayland users
Date: Tue, 06 Oct 2020 08:01:28 +0000
Message-ID: <99692.rc500079832@nixpkgs.nixlore.dev>
In-Reply-To: <99692.rc500011486@nixpkgs.nixlore.dev>
References: <99692@nixpkgs.nixlore.dev> <99692.rc500011486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99692#discussion_r500079832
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

After reading the patch, which doesn't support making pipewire optional, I am actually in favor of just dropping it or making it at least non-default. I am even less motivated to maintain this now then I was before looking at the patch. It seems like it needs to at least contain one more feature flag check in `media/webrtc/trunk/webrtc/modules/desktop_capture/desktop_capture_generic_gn/moz.build`. Probably the same that was applied in `media/webrtc/trunk/webrtc/modules/desktop_capture/BUILD.gn`. And `pipewire` and `spa` should be discovered via pkg_config (like in the other case) not just via hardcoded paths.

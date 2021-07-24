From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enforce that package argument defaults are applied, cleans up optional dependency convention
Date: Sat, 24 Jul 2021 17:19:43 +0000
Message-ID: <131271.rc676023735@nixpkgs.nixlore.dev>
In-Reply-To: <131271.patch.17db5e42f5d2@nixpkgs.nixlore.dev>
References: <131271@nixpkgs.nixlore.dev> <131271.patch.17db5e42f5d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131271#discussion_r676023735
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/fmit/default.nix b/pkgs/applications/audio/fmit/default.nix
> @@ -1,7 +1,7 @@
> [...]
> -, jackSupport ? false, libjack2 ? null
> -, portaudioSupport ? false, portaudio ? null }:
> +, alsaSupport ? true, alsa-lib
> +, jackSupport ? false, libjack2
> +, portaudioSupport ? false, portaudio }:
>  
>  assert alsaSupport -> alsa-lib != null;
>  assert jackSupport -> libjack2 != null;

What are we doing with those? Are you gonna remove them, too or will this be another cleanup PR?

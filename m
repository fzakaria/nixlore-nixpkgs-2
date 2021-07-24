From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enforce that package argument defaults are applied, cleans up optional dependency convention
Date: Sat, 24 Jul 2021 18:15:18 +0000
Message-ID: <131271.rc676029043@nixpkgs.nixlore.dev>
In-Reply-To: <131271.rc676023735@nixpkgs.nixlore.dev>
References: <131271@nixpkgs.nixlore.dev> <131271.rc676023735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131271#discussion_r676029043
X-GitHub-Login: infinisil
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

Using `null` to indicate absence of a dependency can still make sense, which can be done with `.override` or overlays. So these checks would still give early errors in some cases.

Personally I'm not sure how useful these assertions are though, maybe we should think about removing them at some point.

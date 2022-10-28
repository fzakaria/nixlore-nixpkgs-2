From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.05] pjsip: add patches for CVE-2022-39269 & CVE-2022-39244
Date: Fri, 28 Oct 2022 18:53:34 +0000
Message-ID: <198154.rc1008357200@nixpkgs.nixlore.dev>
In-Reply-To: <198154.rc1007555163@nixpkgs.nixlore.dev>
References: <198154@nixpkgs.nixlore.dev> <198154.rc1007555163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198154#discussion_r1008357200
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jami/daemon.nix b/pkgs/applications/networking/instant-messengers/jami/daemon.nix
> @@ -67,7 +67,11 @@ let
> [...]
>        src = fetchFromGitHub src-args;
>  
> -      patches = old.patches ++ (map (x: patch-src + x) (readLinesToList ./config/pjsip_patches));
> +      patches = map (x: patch-src + x) (readLinesToList ./config/pjsip_patches);
> +
> +      meta = {
> +        knownVulnerabilities = [ "CVE-2022-39269" "CVE-2022-39244" ];
> +      } // old.meta;

I think we need to bump jami to a version after https://git.jami.net/savoirfairelinux/jami-daemon/-/commit/120eb26bcce66dd5edf3c517693f79337b11b53c, not for CVE-2022-39269 & CVE-2022-39244, but for the issues addressed in the pjsip 2.12.1 release (https://github.com/pjsip/pjproject/releases/tag/2.12.1) which go well beyond the pjmedia component.

But we should do that in unstable first and port it back to 22.05 in a separate PR. For now I'll remove the `jami` section from this PR.

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] invidious: unstable-2022-03-16 -> unstable-2022-05-04
Date: Tue, 26 Apr 2022 18:32:15 +0000
Message-ID: <167195.rc859028491@nixpkgs.nixlore.dev>
In-Reply-To: <167195.patch.9a1264cab0c0@nixpkgs.nixlore.dev>
References: <167195@nixpkgs.nixlore.dev> <167195.patch.9a1264cab0c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167195#discussion_r859028491
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/invidious/lsquic.nix b/pkgs/servers/invidious/lsquic.nix
> @@ -13,7 +23,40 @@ let
>      patches = [
>        # Use /etc/ssl/certs/ca-certificates.crt instead of /etc/ssl/cert.pem
>        ./use-etc-ssl-certs.patch
> +
> +      # fix gcc11 build errors
> +      (fetchGitilesPatch {
> +        name = "fix-mismatch-between-header-and-implementation-of-bn_sqr_comba8.patch";
> +        url = "https://boringssl.googlesource.com/boringssl/+/139adff9b27eaf0bdaac664ec4c9a7db2fe3f920";

Are all these patches in boringssl master? If so, why not just update boringssl?

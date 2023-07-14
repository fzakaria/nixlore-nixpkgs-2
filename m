From: "dotemup" <dotemup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaac: init at 1.0-beta182
Date: Fri, 14 Jul 2023 01:30:34 +0000
Message-ID: <242764.rc1263186355@nixpkgs.nixlore.dev>
In-Reply-To: <242764.rc1263061189@nixpkgs.nixlore.dev>
References: <242764@nixpkgs.nixlore.dev> <242764.rc1263061189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242764#discussion_r1263186355
X-GitHub-Login: dotemup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/yaac/default.nix b/pkgs/applications/radio/yaac/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  version = "1.0-beta181";
> +  pname = "yaac";
> +
> +  src = fetchzip {
> +    url = "https://www.ka2ddo.org/ka2ddo/YAAC.zip";

Doing an ant build now with fetchsvn, it's a little funky with the way it's unpacked now though. Reinstating unzip in install phase to unpack the zip the ant build creates. Appears to be working, just need to test the application to ensure it works as expected for usage.

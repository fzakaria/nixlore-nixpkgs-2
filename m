From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin-ffmpeg: 5.1.2-8 -> 6.0-4, nv-codec-headers-12: init at 12.0.16.0
Date: Sat, 22 Jul 2023 18:23:12 +0000
Message-ID: <239467.rc1271329036@nixpkgs.nixlore.dev>
In-Reply-To: <239467.rc1271328370@nixpkgs.nixlore.dev>
References: <239467@nixpkgs.nixlore.dev> <239467.rc1271328370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239467#discussion_r1271329036
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
> @@ -1,21 +1,21 @@
> [...]
>  , fetchFromGitHub
>  , lib
>  }:
>  
> -(ffmpeg_5-full.override {
> -  nv-codec-headers = nv-codec-headers-11;
> +(ffmpeg_6-full.override {
> +  nv-codec-headers-11 = nv-codec-headers-12;

This is a quirk of the ffmpeg derivation, it takes both unversioned `nv-codec-headers` (currently v9) and `nv-codec-headers-11`):

https://github.com/NixOS/nixpkgs/blob/ac5000d72beb3cdcae1c8cf81b4fd71f696ce402/pkgs/development/libraries/ffmpeg/generic.nix#L232-L233

and then depending on the version of FFmpeg source it chooses the version of headers used:

https://github.com/NixOS/nixpkgs/blob/ac5000d72beb3cdcae1c8cf81b4fd71f696ce402/pkgs/development/libraries/ffmpeg/generic.nix#L555

As I am not sure why it is done this way (rather than a traditional override or similar), and this is the first usage of v12, I decided to not mess with it.

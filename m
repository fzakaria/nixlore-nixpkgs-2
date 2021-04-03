From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio3_8: 3.8.2.0 -> 3.8.3.0
Date: Sat, 03 Apr 2021 20:19:36 +0000
Message-ID: <118347.rc606706354@nixpkgs.nixlore.dev>
In-Reply-To: <118347.patch.525420ef36e5@nixpkgs.nixlore.dev>
References: <118347@nixpkgs.nixlore.dev> <118347.patch.525420ef36e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118347#discussion_r606706354
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/3.8.nix b/pkgs/applications/radio/gnuradio/3.8.nix
> @@ -244,9 +244,11 @@ stdenv.mkDerivation rec {
>      # detected properly. NOTE: qradiolink needs libcodec2 to be detected in
>      # order to build, see https://github.com/qradiolink/qradiolink/issues/67
>      ++ lib.optionals (hasFeature "gr-vocoder" features) [
> +      "-DLIBCODEC2_FOUND=TRUE"

```suggestion
      # From some reason we have to add all of these flags, the issue is reported
      # upstream: https://github.com/gnuradio/gnuradio/issues/4278
      "-DLIBCODEC2_FOUND=TRUE"
```

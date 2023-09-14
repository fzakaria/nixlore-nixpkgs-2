From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-rs: check that system libwebp was linked
Date: Thu, 14 Sep 2023 01:46:37 +0000
Message-ID: <254915.rc1325248772@nixpkgs.nixlore.dev>
In-Reply-To: <254915.rc1325237512@nixpkgs.nixlore.dev>
References: <254915@nixpkgs.nixlore.dev> <254915.rc1325237512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254915#discussion_r1325248772
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
> @@ -242,6 +242,14 @@ stdenv.mkDerivation rec {
>      runHook postCheck
>    '';
>  
> +  doInstallCheck = (lib.elem "webp" selectedPlugins) && !stdenv.hostPlatform.isStatic &&
> +    stdenv.hostPlatform.parsed.kernel.execFormat == lib.systems.parse.execFormats.elf;

Ah right, that makes sense. It's late and brain not working right. Ignore this review comment then 😅

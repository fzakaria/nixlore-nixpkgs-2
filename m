From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-rs: check that system libwebp was linked
Date: Thu, 14 Sep 2023 01:31:36 +0000
Message-ID: <254915.rc1325237512@nixpkgs.nixlore.dev>
In-Reply-To: <254915.patch.d984fb33f069@nixpkgs.nixlore.dev>
References: <254915@nixpkgs.nixlore.dev> <254915.patch.d984fb33f069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254915#discussion_r1325237512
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

```suggestion
  doInstallCheck = (lib.elem "webp" selectedPlugins) &&
    stdenv.hostPlatform.parsed.kernel.execFormat == lib.systems.parse.execFormats.elf;
```

Per my above comments, we seem to be able to just get by with just this. Otherwise this change looks good to me and seems to build, thank you!

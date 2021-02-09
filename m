From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squeezelite: 1.9.6.1196 -> 1.9.8.1344
Date: Tue, 09 Feb 2021 14:56:21 +0000
Message-ID: <112517.rc572953949@nixpkgs.nixlore.dev>
In-Reply-To: <112517.rc572912022@nixpkgs.nixlore.dev>
References: <112517@nixpkgs.nixlore.dev> <112517.rc572912022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112517#discussion_r572953949
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/squeezelite/default.nix b/pkgs/applications/audio/squeezelite/default.nix
> @@ -1,41 +1,43 @@
> [...]
> -  opts = [ "-DLINKALL" ]
> -    ++ optional dsdSupport "-DDSD"
> -    ++ optional (!faad2Support) "-DNO_FAAD"
> -    ++ optional ffmpegSupport "-DFFMPEG"
> -    ++ optional opusSupport "-DOPUS"
> -    ++ optional resampleSupport "-DRESAMPLE"
> -    ++ optional sslSupport "-DUSE_SSL";
> +  inherit (lib) optional;

it could, sure, but we're making quite a few calls to optional, so this just means less typing.

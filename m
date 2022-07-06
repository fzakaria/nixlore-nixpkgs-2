From: "DAlperin" <DAlperin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: init at 0.1.1
Date: Wed, 06 Jul 2022 03:40:39 +0000
Message-ID: <180299.rc914385401@nixpkgs.nixlore.dev>
In-Reply-To: <180299.rc914382935@nixpkgs.nixlore.dev>
References: <180299@nixpkgs.nixlore.dev> <180299.rc914382935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180299#discussion_r914385401
X-GitHub-Login: DAlperin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  version = "0.1.1";
> +in
> +stdenv.mkDerivation {
> +  pname = "bun";
> +  version = version;
> +  src = fetchurl {
> +    url = "https://github.com/Jarred-Sumner/bun-releases-for-updater/releases/download/bun-v${version}/bun-linux-x64.zip";
> +    sha256 = "sha256-UcBNcWJ7+ZhoUn9qADl6uovAE6kOHvGgIICk6T0pHA0=";

Yeah, I was trying to avoid having to do that but it may be necessary. The problem is that due to the nature of bun it's a bit of a pain to build from source since it uses forks of zig and the entirety of WebKit and JavaScriptCore which themselves have their own finicky platform specific build jazz etc. But I suppose it may be necessary? What do you think? I'm willing to figure it out sometime this week if need be.

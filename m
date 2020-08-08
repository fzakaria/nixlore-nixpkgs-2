From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Font joypixels emoji
Date: Sat, 08 Aug 2020 20:06:34 +0000
Message-ID: <94892.rc467499665@nixpkgs.nixlore.dev>
In-Reply-To: <94892.rc467299543@nixpkgs.nixlore.dev>
References: <94892@nixpkgs.nixlore.dev> <94892.rc467299543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94892#discussion_r467499665
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/joypixels/default.nix b/pkgs/data/fonts/joypixels/default.nix
> @@ -1,24 +1,95 @@
> [...]
> +
> +let inherit (stdenv.hostPlatform) system;
> +
> +    throwSystem = throw "Unsupported system: ${system}";
> +
> +    systemTag = {
> +      x86_64-darwin = "nix-darwin";
> +      x86_64-linux = "nix-os";

I addressed the grouping but haven't removed any variables yet. Are there any that stand out as particularly unnecessary to you?

From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Font joypixels emoji
Date: Fri, 07 Aug 2020 22:21:14 +0000
Message-ID: <94892.rc467310586@nixpkgs.nixlore.dev>
In-Reply-To: <94892.rc467299543@nixpkgs.nixlore.dev>
References: <94892@nixpkgs.nixlore.dev> <94892.rc467299543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94892#discussion_r467310586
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

I like this. It's what I wanted but I couldn't come up with a way to do it : )

I'll take another critical look at the variables but IMO the very long almost-duplicate values were less readable.

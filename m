From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] zoom.us: darwin support
Date: Sat, 23 Apr 2022 15:55:36 +0000
Message-ID: <166428.rc856934914@nixpkgs.nixlore.dev>
In-Reply-To: <166428.patch.38aec67f6a93@nixpkgs.nixlore.dev>
References: <166428@nixpkgs.nixlore.dev> <166428.patch.38aec67f6a93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166428#discussion_r856934914
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> @@ -28,8 +30,24 @@
> [...]
> -  version = "5.9.6.2225";
> +  inherit (stdenv.hostPlatform) system;
> +  throwSystem = throw "Unsupported system: ${system}";
> +
> +  version = {
> +    aarch64-darwin = "5.10.1.5839";
> +    x86_64-darwin = "5.10.1.5839";
> +    x86_64-linux = "5.9.6.2225";

Let's add a comment here explaining why do we use different versions for different systems, with a link to https://github.com/NixOS/nixpkgs/pull/166085 .

Also, according to [this comment](https://github.com/NixOS/nixpkgs/pull/166085#issuecomment-1106492619) there's a 5.10.3 now.

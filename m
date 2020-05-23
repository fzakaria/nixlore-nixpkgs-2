From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: Return a dummy derivation on unsupported platforms
Date: Sat, 23 May 2020 23:58:26 +0000
Message-ID: <88727.rc429587183@nixpkgs.nixlore.dev>
In-Reply-To: <88727.rc429585139@nixpkgs.nixlore.dev>
References: <88727@nixpkgs.nixlore.dev> <88727.rc429585139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88727#discussion_r429587183
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/slack/default.nix b/pkgs/applications/networking/instant-messengers/slack/default.nix
> @@ -161,6 +162,18 @@ let
> [...]
> +    >&2 echo "There is no Slack derivation for system ${system}"
> +    exit 1
> +  '';
> +
> +in {
> +  x86_64-darwin = darwin;
> +  x86_64-linux = linux;
> +}.${system} or dummyDerivation

This is still not friendly enough IMO and inconsistent with how other derivations behave when trying to build for an unsupported platform.

Simply throwing an error will cause the package not to show up in `nix-env -qaP` which is confusing.

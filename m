From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juce: init at 7.0.7
Date: Wed, 06 Sep 2023 22:36:56 +0000
Message-ID: <253561.rc1317899833@nixpkgs.nixlore.dev>
In-Reply-To: <253561.rc1317306732@nixpkgs.nixlore.dev>
References: <253561@nixpkgs.nixlore.dev> <253561.rc1317306732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253561#discussion_r1317899833
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/juce/default.nix b/pkgs/development/misc/juce/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "juce";
> +  version = "7.0.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "juce-framework";
> +    repo = pname;

fixed in https://github.com/NixOS/nixpkgs/pull/253561/commits/f68bee9915dde4905a9651f57daeebd4fab6ae0c.

Out of curiosity whats the rationale behind not using the `pname` here. I'd seen it used in a few other package derivations and had thought it'd just be a good way to keep the derivation DRY.

Is it because someone could potentially change the `pname` in the future, not realizing it's usage in the `src` and cause the package to break?

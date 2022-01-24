From: "simeoncarstens" <simeoncarstens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.tensorflow-probability: 0.8.0 -> 0.15.0
Date: Mon, 24 Jan 2022 09:31:38 +0000
Message-ID: <156027.rc790554788@nixpkgs.nixlore.dev>
In-Reply-To: <156027.rc790207950@nixpkgs.nixlore.dev>
References: <156027@nixpkgs.nixlore.dev> <156027.rc790207950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156027#discussion_r790554788
X-GitHub-Login: simeoncarstens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-probability/default.nix b/pkgs/development/python-modules/tensorflow-probability/default.nix
> @@ -11,47 +9,31 @@
> [...]
>      name = "${pname}-${version}-py2.py3-none-any.whl";
> -
> -    src = fetchFromGitHub {
> -      owner = "tensorflow";
> -      repo = "probability";
> -      rev = version;
> -      sha256 = "07cm8zba8n0ihzdm3k4a4rsg5v62xxsfvcw4h0niz91c0parqjqy";
> +    src = builtins.fetchurl {

Definitely, thanks. I can't even remember why I used `fetchurl` in the first place.

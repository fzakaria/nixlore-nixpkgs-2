From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hysteria: init at 1.1.0
Date: Mon, 08 Aug 2022 21:43:15 +0000
Message-ID: <184591.rc940689219@nixpkgs.nixlore.dev>
In-Reply-To: <184591.rc940636709@nixpkgs.nixlore.dev>
References: <184591@nixpkgs.nixlore.dev> <184591.rc940636709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184591#discussion_r940689219
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hysteria/default.nix b/pkgs/tools/networking/hysteria/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +}:
> +buildGoModule rec {
> +  pname = "hysteria";
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "HyNetwork";
> +    repo = "${pname}";

@Mindavi Overriding `pname` in this case is fine (and preferred, AFAIK, to avoid repetition) since it's not going off of the final value of `pname`, only the initial value.

If this was using overlay-style `mkDerivation`, you'd be correct. But that's not the case here.

From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use fetchFromGitHub when possible
Date: Tue, 11 May 2021 14:07:51 +0000
Message-ID: <122582.rc630202211@nixpkgs.nixlore.dev>
In-Reply-To: <122582@nixpkgs.nixlore.dev>
References: <122582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122582#discussion_r630202211
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wiki-js/default.nix b/pkgs/servers/web-apps/wiki-js/default.nix
> @@ -1,12 +1,14 @@
> [...]
> -  src = fetchurl {
> -    url = "https://github.com/Requarks/wiki/releases/download/${version}/${pname}.tar.gz";
> -    sha256 = "sha256-k2G+jUne/lq0dRJsIQpWlRFg1Nq92bM28YkawKOKlsI=";
> +  src = fetchFromGitHub {
> +    owner = "Requarks";
> +    repo = "wiki";
> +    rev = version;
> +    sha256 = "pM2sbs6ruzXxg1EiWTzPgj8IORA2Kawe79POlrQFSkc=";

I'm pretty sure that this one is wrong since it's a tarball which also contains node_modules.

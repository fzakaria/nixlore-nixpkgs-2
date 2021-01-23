From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add fetcher: fetchFromSourcehut
Date: Sat, 23 Jan 2021 21:14:56 +0000
Message-ID: <102225.rc563200182@nixpkgs.nixlore.dev>
In-Reply-To: <102225@nixpkgs.nixlore.dev>
References: <102225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102225#discussion_r563200182
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchsrht/default.nix b/pkgs/build-support/fetchsrht/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +with lib;
> +
> +if !(elem vc [ "git" "hg" ])
> +  then throw "fetchFromSourcehut: Version control ${vc} is not supported"
> +  else assert true;
> +
> +let
> +  baseUrl = "https://${vc}.${domain}/${owner}/${repo}";

Are custom instances *guaranteed* to be set up in a way that this works?

From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add fetcher: fetchFromSourcehut
Date: Sat, 27 Feb 2021 18:36:51 +0000
Message-ID: <102225.rc584172819@nixpkgs.nixlore.dev>
In-Reply-To: <102225.r600183545@nixpkgs.nixlore.dev>
References: <102225@nixpkgs.nixlore.dev> <102225.r600183545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102225#discussion_r584172819
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchsrht/default.nix b/pkgs/build-support/fetchsrht/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +let
> +  baseUrl = "https://${vc}.${domain}/${owner}/${repo}";
> +
> +in fetchzip ({
> +  inherit name;
> +  url = "${baseUrl}/archive/${rev}.tar.gz";
> +  meta.homepage = "${baseUrl}/";

Minor thing: Avoid overwriting the meta set passed by the user completely.

```suggestion
  meta = {
    homepage = "${baseUrl}/";
  } // (args.meta or {});
```

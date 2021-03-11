From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add fetcher: fetchFromSourcehut
Date: Thu, 11 Mar 2021 11:37:56 +0000
Message-ID: <102225.rc592288490@nixpkgs.nixlore.dev>
In-Reply-To: <102225.patch.83a0627f337a@nixpkgs.nixlore.dev>
References: <102225@nixpkgs.nixlore.dev> <102225.patch.83a0627f337a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102225#discussion_r592288490
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchsourcehut/default.nix b/pkgs/build-support/fetchsourcehut/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +let
> +  baseUrl = "https://${vc}.${domain}/${owner}/${repo}";
> +
> +in fetchzip (recursiveUpdate {
> +  inherit name;
> +  url = "${baseUrl}/archive/${rev}.tar.gz";
> +  meta.homepage = "${baseUrl}/";

```suggestion
  meta.homepage = baseUrl;
```

On sr.ht the "/" isn't appended and e.g. `scdoc`'s man page contains "Up-to-date sources can be found at https://git.sr.ht/~sircmpwn/scdoc [...]". So we might want to change this later but it shouldn't really matter much and we could do it at any time.

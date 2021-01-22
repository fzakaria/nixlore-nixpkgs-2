From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.unite-shell: rename to gnomeExtensions.unite
Date: Fri, 22 Jan 2021 03:30:50 +0000
Message-ID: <109880.rc562365916@nixpkgs.nixlore.dev>
In-Reply-To: <109880.patch.3a77187c8a72@nixpkgs.nixlore.dev>
References: <109880@nixpkgs.nixlore.dev> <109880.patch.3a77187c8a72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109880#discussion_r562365916
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -730,6 +730,9 @@ mapAliases ({
>    youtubeDL = youtube-dl;  # added 2014-10-26
>    ytop = throw "ytop has been abandoned by upstream. Consider switching to bottom instead";
>    zdfmediathk = mediathekview; # added 2019-01-19
> +  gnomeExtensions = self // {
> +    unite-shell = self.unite; # added 2021-01-19
> +  };

pretty sure self refers to pkgs
```suggestion
  gnomeExtensions = gnomeExtensions // {
    unite-shell = gnomeExtensions.unite; # added 2021-01-19
  };
```

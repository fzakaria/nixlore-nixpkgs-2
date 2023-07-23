From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetch9front: init
Date: Sun, 23 Jul 2023 16:15:54 +0000
Message-ID: <244010.rc1271475407@nixpkgs.nixlore.dev>
In-Reply-To: <244010.patch.db097eb3b5b8@nixpkgs.nixlore.dev>
References: <244010@nixpkgs.nixlore.dev> <244010.patch.db097eb3b5b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244010#discussion_r1271475407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetch9front/default.nix b/pkgs/build-support/fetch9front/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +      passthru = {
> +        inherit gitRepoUrl;
> +      };
> +    }) // passthruAttrs // { inherit name; };
> +  in
> +
> +  fetcher fetcherArgs // { meta.homepage = "https://${domain}/${owner}/${repo}/HEAD/info.html"; inherit rev; }

Not a fan of meta.homepage here since you can't click onto that when reviewing.

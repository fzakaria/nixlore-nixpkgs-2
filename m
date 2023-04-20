From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: build from source
Date: Thu, 20 Apr 2023 22:40:51 +0000
Message-ID: <226974.rc1173151473@nixpkgs.nixlore.dev>
In-Reply-To: <226974.patch.e6a04bc9eff5@nixpkgs.nixlore.dev>
References: <226974@nixpkgs.nixlore.dev> <226974.patch.e6a04bc9eff5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226974#discussion_r1173151473
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/forgejo/package-json-npm-build-frontend.patch b/pkgs/applications/version-management/forgejo/package-json-npm-build-frontend.patch
> @@ -0,0 +1,14 @@
> [...]
> +@@ -79,5 +79,8 @@
> +     "defaults",
> +     "not ie > 0",
> +     "not ie_mob > 0"
> +-  ]
> ++  ],
> ++  "scripts": {
> ++    "build": "npx webpack"

npx potentially tries to download packages, we want to run the webpack from our node_modules directory.

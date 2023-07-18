From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init: chromium darwin
Date: Tue, 18 Jul 2023 17:17:47 +0000
Message-ID: <244152.rc1267090125@nixpkgs.nixlore.dev>
In-Reply-To: <244152.r1535534298@nixpkgs.nixlore.dev>
References: <244152@nixpkgs.nixlore.dev> <244152.r1535534298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244152#discussion_r1267090125
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/darwin/default.nix b/pkgs/applications/networking/browsers/chromium/darwin/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  version = spec.version;
> +  src = fetchzip {
> +    url = "https://commondatastorage.googleapis.com/chromium-browser-snapshots/${spec.arch}/${spec.version}/chrome-mac.zip";
> +    sha256 = spec.sha256;
> +  };
> +
> +  wrapBinary = true;
> +  packageMeta = {

Maybe we can set `hydraPlatforms = []`? Since we're just fetching an archive and unpacking it, having Hydra build and cache it isn't very useful.

From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi.packages.a4ksubtitles: init at 2.3.0
Date: Mon, 22 Mar 2021 03:12:07 +0000
Message-ID: <117163.rc598400041@nixpkgs.nixlore.dev>
In-Reply-To: <117163.patch.f875d996fb2c@nixpkgs.nixlore.dev>
References: <117163@nixpkgs.nixlore.dev> <117163.patch.f875d996fb2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117163#discussion_r598400041
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi-packages/a4ksubtitles/default.nix b/pkgs/applications/video/kodi-packages/a4ksubtitles/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  pname = "a4ksubtitles";
> +  namespace = "service.subtitles.a4ksubtitles";
> +  version = "2.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "a4k-openproject";
> +    repo = "a4kSubtitles";
> +    rev = "9855352a7ddd47f900f20601a366fd1ee83b9495";

```suggestion
    rev = "${namespace}/${namespace}-${version}";
```
https://github.com/a4k-openproject/a4kSubtitles/releases/tag/service.subtitles.a4ksubtitles/service.subtitles.a4ksubtitles-2.3.0
Releases seem to follow this format. More specific than just a random git hash, that we're not sure if it actually matches a tag or not.

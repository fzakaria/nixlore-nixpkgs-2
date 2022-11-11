From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-music: init at 1.17.0
Date: Fri, 11 Nov 2022 10:41:49 +0000
Message-ID: <200423.rc1020101040@nixpkgs.nixlore.dev>
In-Reply-To: <200423.patch.7adf32776e0e@nixpkgs.nixlore.dev>
References: <200423@nixpkgs.nixlore.dev> <200423.patch.7adf32776e0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200423#discussion_r1020101040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/youtube-music/default.nix b/pkgs/applications/audio/youtube-music/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {
> +    url = "https://github.com/th-ch/youtube-music/releases/download/v${version}/YouTube-Music-${version}.AppImage";
> +    sha256 = "sha256-3QNmCek6UD0WNaqalIksYWLHGfMgetLRLi8mEM1J39I=";
> +  };
> +
> +  appimageContents = appimageTools.extract { inherit name src; };

```suggestion
  appimageContents = appimageTools.extract { inherit pname src; };
```

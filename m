From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] listen1: init at 2.31.0
Date: Thu, 21 Dec 2023 23:37:36 +0000
Message-ID: <259496.rc1434592088@nixpkgs.nixlore.dev>
In-Reply-To: <259496@nixpkgs.nixlore.dev>
References: <259496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259496#discussion_r1434592088
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/listen1/default.nix b/pkgs/applications/audio/listen1/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  name = "listen1-${version}";
> +  nameExecutable = pname;
> +  src = fetchurl {
> +    url = "https://github.com/listen1/listen1_desktop/releases/download/v${version}/listen1_${version}_linux_x86_64.AppImage";
> +    name = "listen1-${version}.AppImage";
> +    sha256 = "9d80ca7b157356ec0f9affde2bd701d280128171196eb3ebcea3eee4e1e4e8d4";
> +  };
> +  appimageContents = appimageTools.extractType2 { inherit name src; };

```suggestion
  appimageContents = appimageTools.extractType2 { inherit pname version src; };
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-trimmer: init at 0.7.1
Date: Fri, 08 Jul 2022 12:07:17 +0000
Message-ID: <179817.rc916753908@nixpkgs.nixlore.dev>
In-Reply-To: <179817.patch.a9bb87ab34b4@nixpkgs.nixlore.dev>
References: <179817@nixpkgs.nixlore.dev> <179817.patch.a9bb87ab34b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179817#discussion_r916753908
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/video-trimmer/default.nix b/pkgs/applications/video/video-trimmer/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +  src = fetchFromGitLab {
> +    domain = "gitlab.gnome.org";
> +    owner = "YaLTeR";
> +    repo = "video-trimmer";
> +    rev = "v${version}";
> +    sha256 = "sha256-D7wjJkdqqjjwwYEUZnNr7hFQK59wfTnaCLXCy+SK8Jo=";
> +  };
> +

```suggestion

  postPatch = ''
    chmod +x build-aux/meson/postinstall.py
    patchShebangs build-aux/meson/postinstall.py
  '';


```

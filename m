From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] skytemple: init at 1.2.3
Date: Sun, 30 May 2021 17:13:06 +0000
Message-ID: <124977.rc642103882@nixpkgs.nixlore.dev>
In-Reply-To: <124977.patch.fb651e653be9@nixpkgs.nixlore.dev>
References: <124977@nixpkgs.nixlore.dev> <124977.patch.fb651e653be9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124977#discussion_r642103882
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-desmume/default.nix b/pkgs/development/python-modules/py-desmume/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "SkyTemple";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1chsg70k8kqnlasn88b04ww3yl0lay1bjxvz6lhp6s2cvsxv03x1";
> +  };
> +
> +  patchPhase = "cp -R --no-preserve=mode ${desmume} __build_desmume";

```suggestion
  postPhase = ''
    cp -r --no-preserve=mode ${desmume} __build_desmume
  '';
```

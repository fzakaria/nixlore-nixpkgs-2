From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerd-font-patcher: init at 2.1.0
Date: Mon, 25 Oct 2021 08:29:20 +0000
Message-ID: <142695.rc735371020@nixpkgs.nixlore.dev>
In-Reply-To: <142695.patch.f3b984bae54b@nixpkgs.nixlore.dev>
References: <142695@nixpkgs.nixlore.dev> <142695.patch.f3b984bae54b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142695#discussion_r735371020
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nerd-font-patcher/default.nix b/pkgs/applications/misc/nerd-font-patcher/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  propagatedBuildInputs = with python3Packages; [ fontforge ];
> +
> +  format = "other";
> +
> +  patchPhase = ''
> +    sed -i font-patcher \
> +      -e 's,__dir__ + "/src,"'$out'/share/${pname},'

```suggestion
      -e 's,__dir__ + "/src,"'$out'/share/nerd-font-patcher,'
```

From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corrscope: init at 0.7.0
Date: Mon, 15 Mar 2021 12:41:56 +0000
Message-ID: <114221.rc594300635@nixpkgs.nixlore.dev>
In-Reply-To: <114221.patch.9d9603e3825b@nixpkgs.nixlore.dev>
References: <114221@nixpkgs.nixlore.dev> <114221.patch.9d9603e3825b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114221#discussion_r594300635
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/corrscope/default.nix b/pkgs/applications/video/corrscope/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  propagatedBuildInputs = with python3Packages; [ appdirs attrs click matplotlib numpy pyqt5 ruamel_yaml ];
> +
> +  dontWrapQtApps = true;
> +
> +  preFixup = ''
> +    makeWrapperArgs+=(
> +      --prefix PATH : ${lib.makeBinPath [ ffmpeg ]}

```suggestion
      --prefix PATH : ${ffmpeg}/bin
```

From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify-cli-linux: init at 1.6.0
Date: Tue, 27 Oct 2020 16:24:34 +0000
Message-ID: <101547.rc512839639@nixpkgs.nixlore.dev>
In-Reply-To: <101547.patch.8d830311ecd5@nixpkgs.nixlore.dev>
References: <101547@nixpkgs.nixlore.dev> <101547.patch.8d830311ecd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101547#discussion_r512839639
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify-cli-linux/default.nix b/pkgs/applications/audio/spotify-cli-linux/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  preBuild = ''
> +    substituteInPlace spotifycli/spotifycli.py \
> +      --replace dbus-send ${dbus}/bin/dbus-send
> +  '';
> +
> +  disabled = !python3Packages.isPy3k;
> +  propagatedBuildInputs = [ python3Packages.lyricwikia python3Packages.dbus-python ];

```suggestion
  propagatedBuildInputs = with python3Packages; [ lyricwikia dbus-python ];
```

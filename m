From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octoprint.python.pkgs.octolapse: init at 0.4.1
Date: Sun, 05 Sep 2021 08:31:36 +0000
Message-ID: <136513.rc702388488@nixpkgs.nixlore.dev>
In-Reply-To: <136513.patch.2fe87635b523@nixpkgs.nixlore.dev>
References: <136513@nixpkgs.nixlore.dev> <136513.patch.2fe87635b523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136513#discussion_r702388488
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
> @@ -399,6 +399,27 @@ in {
> [...]
> +    };
> +
> +    propagatedBuildInputs = with super; [ awesome-slugify setuptools pillow sarge six psutil file_read_backwards ];
> +
> +    meta = with lib; {
> +      description = "Stabilized timelapses for Octoprint";
> +      homepage = "https://github.com/FormerLurker/OctoLapse";
> +      license = licenses.agpl3;

According to the file headers (e.g., [1](https://github.com/FormerLurker/Octolapse/blob/master/octoprint_octolapse/data/lib/c/parsed_command.cpp) and [2](https://github.com/FormerLurker/Octolapse/blob/master/octoprint_octolapse/test/test_settings.py)) the license is `AGPL3+`.

```suggestion
      license = licenses.agpl3Plus;
```

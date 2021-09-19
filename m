From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octoprint.python.pkgs.octolapse: init at 0.4.1
Date: Sun, 19 Sep 2021 18:53:25 +0000
Message-ID: <136513.rc711787428@nixpkgs.nixlore.dev>
In-Reply-To: <136513.rc711707316@nixpkgs.nixlore.dev>
References: <136513@nixpkgs.nixlore.dev> <136513.rc711707316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136513#discussion_r711787428
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
> @@ -399,6 +399,27 @@ in {
> [...]
> +    src = fetchFromGitHub {
> +      owner = "FormerLurker";
> +      repo = pname;
> +      rev = "v${version}";
> +      sha256 = "13q20g7brabplc198jh67lk65rn140r8217iak9b2jy3in8fggv4";
> +    };
> +
> +    propagatedBuildInputs = with super; [ awesome-slugify setuptools pillow sarge six psutil file_read_backwards ];

A -full package with all optional plugins isn't a pattern I've seen often in nixpkgs. For example:

https://github.com/NixOS/nixpkgs/tree/master/pkgs/servers/monitoring/grafana
https://github.com/NixOS/nixpkgs/tree/master/pkgs/servers/roundcube
https://github.com/NixOS/nixpkgs/tree/master/pkgs/shells/fish
https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/networking/cluster/helm

Gimp has plugins, and has a wrapper package `gimp-with-plugins`, but even this defaults to `plugins ? null`
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/graphics/gimp/wrapper.nix

Gimp differs from the above packages in having its plugins exposed as `gimpPlugins.<name>`. Yosys does something similar. This might be less confusing than having a -full package with all plugins, especially given some of these plugins are very situational and not needed by most people. The [ender3v2tempfix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/octoprint/plugins.nix#L150) plugin, for example, is essential if and only if you have an ender 3 v2 printer.

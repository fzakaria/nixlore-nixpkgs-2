From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octoprint.python.pkgs.octolapse: init at 0.4.1
Date: Sun, 19 Sep 2021 08:34:49 +0000
Message-ID: <136513.rc711707316@nixpkgs.nixlore.dev>
In-Reply-To: <136513.patch.2fe87635b523@nixpkgs.nixlore.dev>
References: <136513@nixpkgs.nixlore.dev> <136513.patch.2fe87635b523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136513#discussion_r711707316
X-GitHub-Login: urbas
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

```suggestion
    propagatedBuildInputs = with super; [ awesome-slugify setuptools pillow sarge six psutil file-read-backwards ];
```

Thinking more about this, I wonder why this doesn't fail the build. Shouldn't these plugins be included in `octoprint`'s build somehow? Maybe there should be an `octoprint-full` package in `all-packages.nix` or something like that?

Would you know how is one supposed to use these plugins or at least build them?

Edit: Okay, found a way to build this:
```bash
% nix build -Lvf . --no-link pkgs.octoprint.python.pkgs.octolapse
error: undefined variable 'file_read_backwards' at /home/mat/programming/nixpkgs/pkgs/applications/misc/octoprint/plugins.nix:413:94
(use '--show-trace' to show detailed location information)
```

I would vote to add a `octoprint-full` into the top-level and make sure these plugins actually build.

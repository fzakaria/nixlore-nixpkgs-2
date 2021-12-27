From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dearpygui: init at 1.1.3
Date: Mon, 27 Dec 2021 16:59:43 +0000
Message-ID: <152335.rc775578493@nixpkgs.nixlore.dev>
In-Reply-To: <152335.patch.475bb2a607c4@nixpkgs.nixlore.dev>
References: <152335@nixpkgs.nixlore.dev> <152335.patch.475bb2a607c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152335#discussion_r775578493
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dearpygui/default.nix b/pkgs/development/python-modules/dearpygui/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    cp -r ${imgui}/* Dependencies/imgui
> +  '';
> +
> +  # CMake needs to be run by setuptools rather than by its hook
> +  dontUseCmakeConfigure = true;
> +
> +  meta = with lib; {
> +    description = "An easy-to-use, dynamic, GPU-Accelerated, cross-platform graphical user interface toolkit(GUI) for Python. It is “built with” Dear ImGui.";

Should be able to fit on a ~120 character line
```suggestion
    description = "Cross-platform graphical user interface toolkit(GUI) for Python";
```
Also, no `.` for description

From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python39Packages.pyautogui: init at 0.9.53
Date: Sat, 04 Dec 2021 12:55:59 +0000
Message-ID: <142698.rc762424028@nixpkgs.nixlore.dev>
In-Reply-To: <142698.rc762377326@nixpkgs.nixlore.dev>
References: <142698@nixpkgs.nixlore.dev> <142698.rc762377326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142698#discussion_r762424028
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyautogui/fixes.patch b/pkgs/development/python-modules/pyautogui/fixes.patch
> @@ -0,0 +1,30 @@
> [...]
> + 
> +     @raisePyAutoGUIImageNotFoundException
> +     def locateOnWindow(*args, **kwargs):
> +-        return pyscreeze.locateOnWindow(*args, **kwargs)
> ++        return pyscreeze.locateOnScreen(*args, **kwargs)
> + 
> +-    locateOnWindow.__doc__ = pyscreeze.locateOnWindow.__doc__
> ++    locateOnWindow.__doc__ = pyscreeze.locateOnScreen.__doc__

We generally prefer to use the patches from PRs, even if the PR itself is not merged yet.

Also, I am not seeing this specific change on the PRs, so I still think this `pyscreeze` change is worth it upsteraming.

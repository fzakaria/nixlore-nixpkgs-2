From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pur: 5.4.1 -> 5.4.2; fix build
Date: Mon, 08 Nov 2021 13:39:26 +0000
Message-ID: <144955.rc744732077@nixpkgs.nixlore.dev>
In-Reply-To: <144955.rc744672053@nixpkgs.nixlore.dev>
References: <144955@nixpkgs.nixlore.dev> <144955.rc744672053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144955#discussion_r744732077
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pur/default.nix b/pkgs/development/python-modules/pur/default.nix
> @@ -1,19 +1,26 @@
> [...]
> +  py = python3.override {
> +    packageOverrides = self: super: {
> +      click = self.callPackage ../../../development/python-modules/click/7.nix { };
> +    };
> +  };
> +  inherit (py.pkgs) buildPythonPackage click pytestCheckHook;
> +in
> +

Thank you for this detailed explanation! 
As I already said in the description, this python module does not work with click versions 8.0 or higher.
The maintainers are aware of this, and have promised to fix it but no progress has been made in the last two months. 

I only saw this package failing on hydra, and thought the fix was trivial, not knowing it could cause problems.

As a workaround, is what I suggested [here](https://github.com/NixOS/nixpkgs/pull/144955#discussion_r744192060) a valid alternative?

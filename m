From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.tensorboard: fix build
Date: Sat, 13 May 2023 15:20:32 +0000
Message-ID: <231669.rc1193002980@nixpkgs.nixlore.dev>
In-Reply-To: <231669.rc1192996806@nixpkgs.nixlore.dev>
References: <231669@nixpkgs.nixlore.dev> <231669.rc1192996806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231669#discussion_r1193002980
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorboard/default.nix b/pkgs/development/python-modules/tensorboard/default.nix
> @@ -26,7 +26,7 @@ buildPythonPackage rec {
>    pname = "tensorboard";
>    version = "2.11.0";
>    format = "wheel";
> -  disabled = pythonOlder "3.6" || pythonAtLeast "3.11";

I don't know. From what I see, what breaks it is having it disabled because it builds for Python 3.11. I'm not aware of a GitHub issue related. I have proposed what works for me. Having this package disabled breaks other python packages for python 3.11, such as `torchaudio`.

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ical2orgpy: init at 0.4.0
Date: Sat, 03 Jun 2023 09:06:17 +0000
Message-ID: <203015.rc1215358376@nixpkgs.nixlore.dev>
In-Reply-To: <203015.r1459109084@nixpkgs.nixlore.dev>
References: <203015@nixpkgs.nixlore.dev> <203015.r1459109084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203015#discussion_r1215358376
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4414,6 +4414,8 @@ self: super: with self; {
>  
>    ical = callPackage ../development/python-modules/ical { };
>  
> +  ical2orgpy = callPackage ../development/python-modules/ical2orgpy { };

Reading upstream's README, this seems more like a script rather then a python module, hence it should be in `all-packages.nix`.

When moving it to there, use `callPackage` (and not `python3Packages.callPackage` and use `python3Packages.buildPythonPackage` in there.

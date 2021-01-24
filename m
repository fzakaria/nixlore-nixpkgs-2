From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Qt: Do not require mkDerivation
Date: Sun, 24 Jan 2021 16:29:02 +0000
Message-ID: <108888.rc563316409@nixpkgs.nixlore.dev>
In-Reply-To: <108888.rc559768939@nixpkgs.nixlore.dev>
References: <108888@nixpkgs.nixlore.dev> <108888.rc559768939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108888#discussion_r563316409
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -22,6 +22,7 @@
>    libGL,
>    buildExamples ? false,
>    buildTests ? false,
> +  debug ? false,
>    developerBuild ? false,

According to the upstream build documentation, a "developer build" is an in-source build of Qt for developers. I have no idea why that would be useful to have in Nixpkgs, but I will make sure that we respect that flag for the purpose of propagating the correct CFLAGS.

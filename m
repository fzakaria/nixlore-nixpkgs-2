From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pass-secret-service: init at unstable-2020-04-12
Date: Wed, 04 Nov 2020 17:51:34 +0000
Message-ID: <102764.rc517525788@nixpkgs.nixlore.dev>
In-Reply-To: <102764.rc517450933@nixpkgs.nixlore.dev>
References: <102764@nixpkgs.nixlore.dev> <102764.rc517450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102764#discussion_r517525788
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pass-secret-service/default.nix b/pkgs/applications/misc/pass-secret-service/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchFromGitHub, python3 }:
> +
> +with stdenv.lib;
> +with python3.pkgs;
> +
> +buildPythonApplication rec {
> +  pname = "pass_secret_service";
> +  # Official release in PyPI is old, let's use latest from GitHub

Yes, I agree. I looked into this a bit more carefully now: The release in PyPI seems to me like a semi-random snapshot of the project and its version number is 0.1a0 - so, not a real release anyway, but alpha. Since then the project has switched from using a seemingly abandoned D-Bus package `pydbus` and started using maintained `dbus-next`. So, in my opinion, this unstable version makes perfect sense. What do you think? If so, I could write this more detailed reasoning in that comment.

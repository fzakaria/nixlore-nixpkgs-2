From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gt: init at 2021-09-30
Date: Sat, 22 Jan 2022 18:32:46 +0000
Message-ID: <151919.rc790171146@nixpkgs.nixlore.dev>
In-Reply-To: <151919.rc775006800@nixpkgs.nixlore.dev>
References: <151919@nixpkgs.nixlore.dev> <151919.rc775006800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151919#discussion_r790171146
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/gt/default.nix b/pkgs/os-specific/linux/gt/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  repo = "gt";
> +  rev = "7247547a14b2d092dc03fd83218ae65c2f7ff7d6";
> +  sha256 = "1has9q2sghd5vyi25l3h2hd4d315vvpld076iwwsg01fx4d9vjmg";
> +};
> +in stdenv.mkDerivation {
> +  pname = "gt";
> +  version = "2021-09-30";
> +  src = repo + "/source";

I know what sourceRoot does, but why is it preferable?

EDIT: realised it myself and made the change, the `+ "/source"` approach won't work for tarballs. Please mention this in future when suggesting this change :)

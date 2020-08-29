From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatcam: init at 8.5
Date: Sat, 29 Aug 2020 20:21:43 +0000
Message-ID: <95734.rc479686646@nixpkgs.nixlore.dev>
In-Reply-To: <95734.rc479662330@nixpkgs.nixlore.dev>
References: <95734@nixpkgs.nixlore.dev> <95734.rc479662330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95734#discussion_r479686646
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/flatcam/default.nix b/pkgs/applications/science/electronics/flatcam/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname = "flatcam";
> +  version = "8.5";
> +
> +  src = fetchFromBitbucket {
> +    owner = "jpcgt";
> +    repo = "${pname}";
> +    rev = "533afd6a1772857cb633c011b5e0a15b60b1e92e"; # 8.5 with Red Hat packaging.

They do in fact have tags, but the commit that switched to conventional `setup.py` + `requirements.txt` packaging was done shortly after the last major release and a change in maintainers. The contributor of this commit is the maintainer for the RPM package in Fedora, so sadly this didn't make it into a major release version. There is a ton of work going on right now on a new development branch that will ultimately result in 9.0, but things are a bit messy at the moment. I preemptively packaged `svglib` the last major dependency missing for what will end up being 9.0, and am planning on submitting some pull requests upstream shortly to make building wheels easier and integrate into the Nix flow better. I decided against packaing the beta branch for now.

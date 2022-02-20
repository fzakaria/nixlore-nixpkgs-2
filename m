From: "j-steinbach" <j-steinbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyradio: add requests and dnspython modules
Date: Sun, 20 Feb 2022 17:29:27 +0000
Message-ID: <151584.rc810658648@nixpkgs.nixlore.dev>
In-Reply-To: <151584.rc810529255@nixpkgs.nixlore.dev>
References: <151584@nixpkgs.nixlore.dev> <151584.rc810529255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151584#discussion_r810658648
X-GitHub-Login: j-steinbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pyradio/default.nix b/pkgs/applications/audio/pyradio/default.nix
> @@ -11,6 +11,15 @@ python3Packages.buildPythonApplication rec {
> [...]
>  
> +  propagatedBuildInputs = with python3Packages; [
> +    dnspython
> +    requests
> +  ];
> +
> +  prePatch = ''
> +    sed -i 's/distro = None/distro = NixOS/' pyradio/config

Good point(s). I don't have any strong opinion on this. I choose `sed`, as it is the one being used in the README. I choose NixOS, as just `nix` is confusing (means `nothing` in german/dutch languages). `nixpkgs` is a nice solution.

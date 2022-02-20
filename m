From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyradio: add requests and dnspython modules
Date: Sun, 20 Feb 2022 14:42:20 +0000
Message-ID: <151584.rc810636239@nixpkgs.nixlore.dev>
In-Reply-To: <151584.rc810529255@nixpkgs.nixlore.dev>
References: <151584@nixpkgs.nixlore.dev> <151584.rc810529255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151584#discussion_r810636239
X-GitHub-Login: c0bw3b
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

It's also preferable to use `substituteInPlace` over `sed`.
[Here is one example](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/abcde/default.nix#L27-L28) of its usage in another package.

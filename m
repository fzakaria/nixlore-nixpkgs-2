From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tubeup: init at 0.0.19
Date: Tue, 13 Oct 2020 01:58:38 +0000
Message-ID: <92387.rc503623709@nixpkgs.nixlore.dev>
In-Reply-To: <92387.rc449930443@nixpkgs.nixlore.dev>
References: <92387@nixpkgs.nixlore.dev> <92387.rc449930443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92387#discussion_r503623709
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tubeup/default.nix b/pkgs/development/python-modules/tubeup/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace setup.py --replace "docopt==0.6.2" "docopt"
> +  '';
> +
> +  propagatedBuildInputs = [ internetarchive docopt youtube-dl ];
> +

I opted to add `pythonImportsCheck` for now at least.

I created a PR upstream to fix the tests https://github.com/bibanon/tubeup/pull/127, but unfortunately I don't have much free time nowadays to finish it

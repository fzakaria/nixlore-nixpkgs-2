From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.iterfzf: init at 0.5.0.20.0
Date: Tue, 04 Aug 2020 19:54:06 +0000
Message-ID: <94661.rc465293766@nixpkgs.nixlore.dev>
In-Reply-To: <94661.patch.39fa7a0a75e0@nixpkgs.nixlore.dev>
References: <94661@nixpkgs.nixlore.dev> <94661.patch.39fa7a0a75e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94661#discussion_r465293766
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/iterfzf/default.nix b/pkgs/development/python-modules/iterfzf/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0nrfq1zj4pwlgyd8ra5wl7skdbzvnxdh7wwhyh83y7yax8sp1xvj";
> +  };
> +
> +  propagatedBuildInputs = [
> +    fzf
> +  ];

this will propagate the fzf command to the environment which should be avoided. Patching should be used instead
```suggestion
  prePatch = ''
    substituteInPlace iterfzf/__init__.py  \
      --replace "EXECUTABLE_NAME = 'fzf.exe' if sys.platform == 'win32' else 'fzf'" \
        "EXECUTABLE_NAME = 'fzf.exe' if sys.platform == 'win32' else '${fzf}/bin/fzf'
  '';
```

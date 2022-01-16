From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mutmut: init at 2.2.0
Date: Sun, 16 Jan 2022 22:59:04 +0000
Message-ID: <155234.rc785533349@nixpkgs.nixlore.dev>
In-Reply-To: <155234.patch.4326ef50cfee@nixpkgs.nixlore.dev>
References: <155234@nixpkgs.nixlore.dev> <155234.patch.4326ef50cfee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155234#discussion_r785533349
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mutmut/default.nix b/pkgs/development/python-modules/mutmut/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = pname;
> +    owner = "boxed";
> +    rev = version;
> +    hash = "sha256-G+OL/9km2iUeZ1QCpU73CIWVWMexcs3r9RdCnAsESnY=";
> +  };
> +
> +  postPatch = ''
> +    sed -i 's/junit-xml==1.8/junit-xml==1.9/' requirements.txt

Is there any reason to prefer this instead of `substituteInPlace`?

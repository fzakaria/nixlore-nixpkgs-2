From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lxd-image-server: init at 0.0.4
Date: Tue, 02 Nov 2021 05:17:03 +0000
Message-ID: <144174.rc740726223@nixpkgs.nixlore.dev>
In-Reply-To: <144174.patch.d5315c6a78b6@nixpkgs.nixlore.dev>
References: <144174@nixpkgs.nixlore.dev> <144174.patch.d5315c6a78b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144174#discussion_r740726223
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inotify/default.nix b/pkgs/development/python-modules/inotify/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-fH0fMOKgXbdY9y3yb6AW1VUcaE3JebO6YBfJDtQHiM4=";
> +  };
> +
> +  postPatch = ''
> +    sed -e "s| 02000000| 0o2000000|g" -e "s| 00004000| 0o0004000|g" -i inotify/constants.py
> +  '';

this looks unusual, do you mind adding a comment?

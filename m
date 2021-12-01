From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init python/pass2csv: init at 0.3.2
Date: Wed, 01 Dec 2021 16:28:31 +0000
Message-ID: <148102.rc760354480@nixpkgs.nixlore.dev>
In-Reply-To: <148102.patch.427bfce047a9@nixpkgs.nixlore.dev>
References: <148102@nixpkgs.nixlore.dev> <148102.patch.427bfce047a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148102#discussion_r760354480
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pass2csv/default.nix b/pkgs/development/python-modules/pass2csv/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    repo = pname;
> +    owner = "reinefjord";
> +    rev = "26f796afbab1048e592b282fd2deceffee7d6e51";
> +    sha256 = "sha256:0bp5chbbssanprncrx2dvgn7rvm6h1w6pclxpr5jfhvdm14cinsc";
> +  };
> +

```suggestion
  # Remove once 0.3.2 is released
  postPatch = ''
    cat > setup.py << EOF
    from setuptools import setup
    if __name__ == "__main__":
        setup()
    EOF
  '';

```
From https://github.com/reinefjord/pass2csv/commit/c21ce19ff6b4f6d058734495915a9873538fe733

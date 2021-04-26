From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: 4.1.1 -> 4.1.2
Date: Mon, 26 Apr 2021 17:38:49 +0000
Message-ID: <120751.rc620510888@nixpkgs.nixlore.dev>
In-Reply-To: <120751.patch.6e8ee0e2d87b@nixpkgs.nixlore.dev>
References: <120751@nixpkgs.nixlore.dev> <120751.patch.6e8ee0e2d87b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120751#discussion_r620510888
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
> @@ -51,9 +51,14 @@ python3.pkgs.buildPythonApplication {
> [...]
> +    sha256 = "05m6vbd4sfjk536kwa5wa3kv21jxxqnglx0ddvnmxfhf98371bhk";
>    };
>  
> +  patches = [
> +    # Needed to use dnspython 2.1
> +    ./relax-dnspython-version.patch
> +  ];
> +

You can drop this and the file and replace with this. It seems most of changes like this are done via `substituteInPlace`, not patch.
```
  prePatch = ''
    substituteInPlace contrib/requirements/requirements.txt \
      --replace "dnspython>=2.0,<2.1" "dnspython>=2.0"
  '';
```

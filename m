From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.myst-parser: init at 0.18.0
Date: Fri, 10 Jun 2022 08:39:50 +0000
Message-ID: <177029.rc894295366@nixpkgs.nixlore.dev>
In-Reply-To: <177029.patch.737da0915746@nixpkgs.nixlore.dev>
References: <177029@nixpkgs.nixlore.dev> <177029.patch.737da0915746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177029#discussion_r894295366
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-param-files/default.nix b/pkgs/development/python-modules/pytest-param-files/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    sha256 = "sha256-Q7wWoggJN2w2a2umQHx5TsVcugqpovBEtOKruNMZQ8A=";
> +  };
> +
> +  format = "flit";
> +
> +  nativeBuildInputs = [ flit-core ];
> +
> +  propagatedBuildInputs = [

`pytest` hast to go to `buildInputs`. Otherwise it's not possible to override. This is a `pytest`-specific exception.

```suggestion
  buildInputs = [
```

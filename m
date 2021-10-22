From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parquet-tools: init at 0.2.9
Date: Fri, 22 Oct 2021 11:52:04 +0000
Message-ID: <142562.rc734472612@nixpkgs.nixlore.dev>
In-Reply-To: <142562.rc734464340@nixpkgs.nixlore.dev>
References: <142562@nixpkgs.nixlore.dev> <142562.rc734464340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142562#discussion_r734472612
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parquet-tools/default.nix b/pkgs/development/python-modules/parquet-tools/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace 'thrift = "^0.13.0"' 'thrift = "*"' \
> +      --replace 'halo = "^0.0.29"' 'halo = "*"'
> +  '';
> +
> +  nativeBuildInputs = [ poetry ];

Doesn't look like it:
```
builder for '/nix/store/2yjcbykcrk55zjpwv0hx3msdkgpinfrp-python3.9-parquet-tools-0.2.9.drv' failed with exit code 2; last 10 log lines:
    File "<frozen importlib._bootstrap>", line 1007, in _find_and_load
    File "<frozen importlib._bootstrap>", line 972, in _find_and_load_unlocked
    File "<frozen importlib._bootstrap>", line 228, in _call_with_frames_removed
    File "<frozen importlib._bootstrap>", line 1030, in _gcd_import
    File "<frozen importlib._bootstrap>", line 1007, in _find_and_load
    File "<frozen importlib._bootstrap>", line 984, in _find_and_load_unlocked
  ModuleNotFoundError: No module named 'poetry.masonry'

  Removed file:///build/source from build tracker '/build/pip-req-tracker-gwoobn15'
  Removed build tracker: '/build/pip-req-tracker-gwoobn15'
```

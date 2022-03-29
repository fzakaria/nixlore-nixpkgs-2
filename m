From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.rasterio:_1.2.6_=E2=86=92_1.2.1?= =?utf-8?q?0?=
Date: Tue, 29 Mar 2022 14:13:57 +0000
Message-ID: <166239.rc837529946@nixpkgs.nixlore.dev>
In-Reply-To: <166239.patch.8d7ec2bd7e95@nixpkgs.nixlore.dev>
References: <166239@nixpkgs.nixlore.dev> <166239.patch.8d7ec2bd7e95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166239#discussion_r837529946
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rasterio/default.nix b/pkgs/development/python-modules/rasterio/default.nix
> @@ -7,14 +7,14 @@
> [...]
>      owner = "mapbox";
>      repo = "rasterio";
>      rev = version;
> -    sha256 = "sha256-rf2qdUhbS4Z2+mvlN1RzZvlgTgjqiBoQzry4z5QLSUc=";
> +    sha256 = "sha256-xVGwQfQvxsqYihUYXENJAz9Qp9xBkhsGc/RheRTJxgo=";
>    };
>  
>    checkInputs = [ boto3 pytest pytest-cov packaging hypothesis shapely ] ++ lib.optional (!isPy3k) mock;

This should be adjusted as the module only supports [Python > 3.6](https://github.com/rasterio/rasterio/blob/master/setup.py#L321).

Please also add additionally:

```bash
  disabled = pythonOlder "3.6";
```

Could you remove the dependency on `pytest-cov`. Coverage has no benefit for us.

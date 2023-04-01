From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.ydata-profiling: init at 4.8.3
Date: Sat, 01 Apr 2023 14:15:06 +0000
Message-ID: <224144.rc1155116480@nixpkgs.nixlore.dev>
In-Reply-To: <224144.rc1155107209@nixpkgs.nixlore.dev>
References: <224144@nixpkgs.nixlore.dev> <224144.rc1155107209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224144#discussion_r1155116480
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ydata-profiling/default.nix b/pkgs/development/python-modules/ydata-profiling/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace requirements.txt  \
> +       --replace "numpy>=1.16.0,<1.24" "numpy"  \
> +       --replace "matplotlib>=3.2, <3.7" "matplotlib"  \
> +       --replace "scipy>=1.4.1, <1.10" "scipy"
> +  '';

OK, the error message says the version of ydata-profiling is `0.0.dev0`.
```
error: builder for '/nix/store/dpjzvdca8wraf4qvymq374rv3q4qwxqv-python3.10-ydata-profiling-4.1.2.drv' failed with exit code 1;
       last 10 log lines:
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./ydata_profiling-0.0.dev0-py2.py3-none-any.whl
       > Requirement already satisfied: pandas!=1.4.0,<1.6,>1.1 in /nix/store/2ng0kilm0ijh1z545dl5lyjkvimlzgfh-python3.10-pandas-1.5.3/lib/python3.10/site-packages (from ydata-profiling==0.0.dev0) (1.5.3)
       > Requirement already satisfied: htmlmin==0.1.12 in /nix/store/k77r9w60mmj1i0jsjbxg92d967sxlc2z-python3.10-htmlmin-0.1.12/lib/python3.10/site-packages (from ydata-profiling==0.0.dev0) (0.1.12)
       > ERROR: Could not find a version that satisfies the requirement numpy<1.24,>=1.16.0 (from ydata-profiling) (from versions: none)
       > ERROR: No matching distribution found for numpy<1.24,>=1.16.0
```
Looking at setup.py, I noticed that the version is set to "0.0.dev0" if no VERSION file is found.
https://github.com/ydataai/ydata-profiling/blob/01bd572044f40e859439e7fdd34f5b9cb1d4ecaf/setup.py#L14-L17

I also found that this file is created from the Makefile.
https://github.com/ydataai/ydata-profiling/blob/01bd572044f40e859439e7fdd34f5b9cb1d4ecaf/Makefile#L30
So I was able to build successfully by adding the following phases.
```nix
preBuild = ''
  echo ${version} > VERSION
'';
```

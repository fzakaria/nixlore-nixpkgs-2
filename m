From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.drivelib: init at 0.3.0, python3Packages.expiringdict: init at 1.2.1, git-annex-remote-googledrive: init at 1.3.0
Date: Fri, 08 Jan 2021 05:17:39 +0000
Message-ID: <104919.rc553746681@nixpkgs.nixlore.dev>
In-Reply-To: <104919.rc530598521@nixpkgs.nixlore.dev>
References: <104919@nixpkgs.nixlore.dev> <104919.rc530598521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104919#discussion_r553746681
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-annex-remote-googledrive/default.nix b/pkgs/applications/version-management/git-and-tools/git-annex-remote-googledrive/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1031scjwd5mc2igayg4rbmvb89xdxf1fwkw2101kq3p0grvikp0c";
> +  };
> +
> +  propagatedBuildInputs = [ annexremote drivelib GitPython tenacity humanfriendly ];
> +
> +  # no tests

Changed it to the most common form:
```
$ rg 'doCheck = false' -C1 | rg '#.*$' | sed 's/.*\(#.*$\)/\1/' | sort | uniq -c | sort -h | tail
     11 # no tests implemented
     12 # tests not included with pypi release
     13 # no tests are present
     15 # error: invalid command 'test'
     18 # no tests included
     21 # No tests included
     25 # no tests
     30 # No tests
     46 # No tests in archive
     80 # has no tests
```

From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] databricks-connect: init at 7.1.0
Date: Sat, 29 Aug 2020 22:01:28 +0000
Message-ID: <96638.rc479694255@nixpkgs.nixlore.dev>
In-Reply-To: <96638.rc479689420@nixpkgs.nixlore.dev>
References: <96638@nixpkgs.nixlore.dev> <96638.rc479689420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96638#discussion_r479694255
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/databricks-connect/default.nix b/pkgs/development/python-modules/databricks-connect/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchPypi { inherit pname version sha256; };
> +
> +  sourceRoot = ".";
> +
> +  propagatedBuildInputs = [ py4j six pkgs.jdk ];
> +
> +  doCheck = false;

When running test get the following error. Have to look more in to it. 
```
running test
WARNING: Testing via this command is deprecated and will be removed in a future version. Users looking for a generic test entry point independent of test runner are encouraged to use tox.
running egg_info
writing databricks_connect.egg-info/PKG-INFO
writing dependency_links to databricks_connect.egg-info/dependency_links.txt
writing entry points to databricks_connect.egg-info/entry_points.txt
writing requirements to databricks_connect.egg-info/requires.txt
writing top-level names to databricks_connect.egg-info/top_level.txt
package init file 'deps/bin/__init__.py' not found (or not a regular file)
package init file 'deps/sbin/__init__.py' not found (or not a regular file)
package init file 'deps/jars/__init__.py' not found (or not a regular file)
package init file 'pyspark/python/pyspark/__init__.py' not found (or not a regular file)
package init file 'lib/__init__.py' not found (or not a regular file)
package init file 'deps/data/__init__.py' not found (or not a regular file)
package init file 'deps/licenses/__init__.py' not found (or not a regular file)
package init file 'deps/conf/__init__.py' not found (or not a regular file)
package init file 'deps/examples/__init__.py' not found (or not a regular file)
reading manifest file 'databricks_connect.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no previously-included files matching '*.py[cod]' found anywhere in distribution
warning: no previously-included files matching '__pycache__' found anywhere in distribution
warning: no previously-included files matching '.DS_Store' found anywhere in distribution
writing manifest file 'databricks_connect.egg-info/SOURCES.txt'
running build_ext
Could not find valid SPARK_HOME while searching ['/', '/build/pyspark', '/build/pyspark', '/']
builder for '/nix/store/pmpx14b0j3zlggdf3kzndf76jdpvqxy1-python3.8-databricks-connect-7.1.0.drv' failed with exit code 255
error: build of '/nix/store/pmpx14b0j3zlggdf3kzndf76jdpvqxy1-python3.8-databricks-connect-7.1.0.drv' failed
```

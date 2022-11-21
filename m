From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-airflow: 2.4.1 -> 2.4.3
Date: Mon, 21 Nov 2022 16:34:26 +0000
Message-ID: <202208.rc1028275253@nixpkgs.nixlore.dev>
In-Reply-To: <202208.patch.aef58508e5e8@nixpkgs.nixlore.dev>
References: <202208@nixpkgs.nixlore.dev> <202208.patch.aef58508e5e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202208#discussion_r1028275253
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-airflow/0001-Revert-fix-yarn-warning-from-d3-color-27139.patch b/pkgs/development/python-modules/apache-airflow/0001-Revert-fix-yarn-warning-from-d3-color-27139.patch
> @@ -0,0 +1,51 @@
> [...]
> +index bafd63a368..dad0ebabab 100644
> +--- a/airflow/www/yarn.lock
> ++++ b/airflow/www/yarn.lock
> +@@ -4518,10 +4518,15 @@ d3-collection@1, d3-collection@^1.0.4:
> +   resolved "https://registry.yarnpkg.com/d3-collection/-/d3-collection-1.0.7.tgz#349bd2aa9977db071091c13144d5e4f16b5b310e"
> +   integrity sha512-ii0/r5f4sjKNTfh84Di+DpztYwqKhEyUlKoPrzUFfeSkWxjW49xU2QzO9qrPrNkpdI0XJkfzvmTu8V2Zylln6A==
> +
> +-d3-color@1, "d3-color@1 - 2", d3-color@^3.1.0:

if anyone knows more about yarn and cares to comment, here's the error:

```
airflow-www-modules> [1/4] Resolving packages...                                                                                                                                                                                      
airflow-www-modules> warning Lockfile has incorrect entry for "d3-color@1". Ignoring it.                          
airflow-www-modules> warning Lockfile has incorrect entry for "d3-color@1 - 2". Ignoring it.                      
airflow-www-modules> error Couldn't find any versions for "d3-color" that matches "1" in our cache (possible versions are ""). This is usually caused by a missing entry in the lockfile, running Yarn without the --offline flag may 
help fix this issue.                         
```

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wal_e: 0.6.10 -> 1.1.1
Date: Sun, 01 Nov 2020 19:03:51 +0000
Message-ID: <102264.rc515658833@nixpkgs.nixlore.dev>
In-Reply-To: <102264.patch.10f8bf35c55c@nixpkgs.nixlore.dev>
References: <102264@nixpkgs.nixlore.dev> <102264.patch.10f8bf35c55c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102264#discussion_r515658833
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/wal-e/default.nix b/pkgs/tools/backup/wal-e/default.nix
> @@ -1,22 +1,24 @@
> [...]
> -  propagatedBuildInputs = [
> -    pythonPackages.boto
> -    pythonPackages.gevent
> +  propagatedBuildInputs = with python3Packages; [
> +    boto
> +    gevent
> +    google_cloud_storage
> +  ] ++ [

```suggestion
  propagatedBuildInputs = (with python3Packages; [
    boto
    gevent
    google_cloud_storage
  ]) ++ [
```
otherwise the with will introduce the python3 package set into both lists

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcoredbg: init at 1.2.0-825
Date: Mon, 23 Nov 2020 21:29:46 +0000
Message-ID: <103940.rc529008480@nixpkgs.nixlore.dev>
In-Reply-To: <103940@nixpkgs.nixlore.dev>
References: <103940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103940#discussion_r529008480
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/netcoredbg/create_deps.sh b/pkgs/development/tools/misc/netcoredbg/create_deps.sh
> @@ -0,0 +1,34 @@
> [...]
> +# for all possible package dependencies
> +cd $SCRIPTDIR
> +echo "" > all_versions.txt
> +for lockfile in $(find "$CHECKOUT_PATH" -name packages.lock.json); do
> +    echo "Processing lockfile $lockfile"
> +    python ./process_lockfile.py "$lockfile" >> all_versions.txt
> +done
> +cat all_versions.txt | sed '/^$/d' | sort | uniq > tmp

```suggestion
cat all_versions.txt | sed '/^$/d' | sort -u > tmp
```

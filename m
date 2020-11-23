From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetch-kde-qt.sh: support current layout of download.kde.org
Date: Mon, 23 Nov 2020 16:57:47 +0000
Message-ID: <104684.rc528855738@nixpkgs.nixlore.dev>
In-Reply-To: <104684.patch.2c569589d24f@nixpkgs.nixlore.dev>
References: <104684@nixpkgs.nixlore.dev> <104684.patch.2c569589d24f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104684#discussion_r528855738
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/fetch-kde-qt.sh b/maintainers/scripts/fetch-kde-qt.sh
> @@ -14,19 +14,48 @@ fi
> [...]
>      name=$(echo "$nameVersion" | sed -e 's,-[[:digit:]].*,,' | sed -e 's,-opensource-src$,,' | sed -e 's,-everywhere-src$,,')
>      version=$(echo "$nameVersion" | sed -e 's,^\([[:alpha:]][[:alnum:]]*-\)\+,,')
> -    echo "$name,$version,$src,$filename" >>$csv
> +    path=$(dirname ${src:2})
> +    echo "$name,$version,$sha256,$filename,$path" >>$csv
>  done
> 
> +#read -p "See CSV in $csv"

see above comment

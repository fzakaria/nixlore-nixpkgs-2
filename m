From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdownloader2: init at 2.0
Date: Thu, 09 Sep 2021 13:38:40 +0000
Message-ID: <136998.rc705341841@nixpkgs.nixlore.dev>
In-Reply-To: <136998.patch.7d075d3b7df0@nixpkgs.nixlore.dev>
References: <136998@nixpkgs.nixlore.dev> <136998.patch.7d075d3b7df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136998#discussion_r705341841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/jdownloader2/default.nix b/pkgs/applications/networking/jdownloader2/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    JDJAR=''${JDDIR}/JDownloader.jar
> +    dir=`dirname "$0"`
> +
> +    if [ ! -f ''${JDJAR} ]; then
> +        install -Dm755 $dir/JDownloader.jar ''${JDJAR}
> +    fi
> +
> +    ${jre}/bin/java -jar ''${JDDIR}/JDownloader.jar "''${@}"

Can we use makeWrapper instead?

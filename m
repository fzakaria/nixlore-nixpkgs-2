From: "remgodow" <remgodow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdownloader2: init at 2.0
Date: Thu, 09 Sep 2021 18:40:00 +0000
Message-ID: <136998.rc705603548@nixpkgs.nixlore.dev>
In-Reply-To: <136998.rc705341841@nixpkgs.nixlore.dev>
References: <136998@nixpkgs.nixlore.dev> <136998.rc705341841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136998#discussion_r705603548
X-GitHub-Login: remgodow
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

I could not find a way, even with help from NixOS discord channel. The problem is that JDDIR value must remain unchanged/unsubstituted, so that bash can do the substitution on runtime.

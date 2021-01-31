From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetty: 9.4.35.v20201120 -> 9.4.36.v20210114
Date: Sun, 31 Jan 2021 13:53:40 +0000
Message-ID: <111410.rc567429826@nixpkgs.nixlore.dev>
In-Reply-To: <111410.patch.4368be48510a@nixpkgs.nixlore.dev>
References: <111410@nixpkgs.nixlore.dev> <111410.patch.4368be48510a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111410#discussion_r567429826
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/jetty/default.nix b/pkgs/servers/http/jetty/default.nix
> @@ -2,11 +2,10 @@
> [...]
>    src = fetchurl {
>      url = "https://repo1.maven.org/maven2/org/eclipse/jetty/jetty-distribution/${version}/jetty-distribution-${version}.tar.gz";
> -    name = "jetty-distribution-${version}.tar.gz";
> -    sha256 = "1cpdrqz6wi7fd228lh4ijs82jq51qr5aym6vff464w3y2sd0jbav";
> +    sha256 = "1bsqxzjcdgdg2qdgc64pvrimkn9j2di2s3prlgdpbwi566744q54";
>    };
>  
>    phases = [ "unpackPhase" "installPhase" ];

phases should not be overwritten because it breaks many hooks. Phases which should not run should be disabled.

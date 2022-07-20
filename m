From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opensearch: init at 2.5.0
Date: Wed, 20 Jul 2022 16:14:53 +0000
Message-ID: <175000.rc925807926@nixpkgs.nixlore.dev>
In-Reply-To: <175000.patch.9e9007e45fec@nixpkgs.nixlore.dev>
References: <175000@nixpkgs.nixlore.dev> <175000.patch.9e9007e45fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175000#discussion_r925807926
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/opensearch/default.nix b/pkgs/servers/search/opensearch/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +    wrapProgram $out/bin/opensearch-plugin --set JAVA_HOME "${jre_headless}"
> +  '';
> +
> +  meta = {
> +    description = "Open Source, Distributed, RESTful Search Engine";
> +    license = lib.licenses.asl20;
> +    platforms = lib.platforms.unix;

since this fetches a `linux-x64.tar.gz`, isn't this architecture specific?

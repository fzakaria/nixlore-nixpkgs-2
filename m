From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opensearch: init at 2.5.0
Date: Tue, 31 Jan 2023 21:01:22 +0000
Message-ID: <175000.rc1092477053@nixpkgs.nixlore.dev>
In-Reply-To: <175000.rc1092298451@nixpkgs.nixlore.dev>
References: <175000@nixpkgs.nixlore.dev> <175000.rc1092298451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175000#discussion_r1092477053
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/opensearch/opensearch-home-fix.patch b/pkgs/servers/search/opensearch/opensearch-home-fix.patch
> @@ -0,0 +1,26 @@
> [...]
> +-OPENSEARCH_HOME=`cd "$OPENSEARCH_HOME"; pwd`
> +-
> +-while [ "`basename "$OPENSEARCH_HOME"`" != "bin" ]; do
> +-  OPENSEARCH_HOME=`dirname "$OPENSEARCH_HOME"`
> +-done
> +-OPENSEARCH_HOME=`dirname "$OPENSEARCH_HOME"`
> ++if [ -z "$OPENSEARCH_HOME" ]; then
> ++    echo "You must set the OPENSEARCH_HOME var" >&2

Cool! What do you think about adding a small nixos test to continuously validate that everything is still working?

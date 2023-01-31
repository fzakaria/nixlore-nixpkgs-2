From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opensearch: init at 2.5.0
Date: Tue, 31 Jan 2023 18:01:37 +0000
Message-ID: <175000.rc1092300805@nixpkgs.nixlore.dev>
In-Reply-To: <175000.rc1092298451@nixpkgs.nixlore.dev>
References: <175000@nixpkgs.nixlore.dev> <175000.rc1092298451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175000#discussion_r1092300805
X-GitHub-Login: shyim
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

see this as example how to get it up running :)
https://github.com/cachix/devenv/blob/main/src/modules/services/elasticsearch.nix#L35-L80


I can adjust also the existing elastic search module to get it running out of the box :)

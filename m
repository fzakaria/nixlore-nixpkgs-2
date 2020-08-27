From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: fix wording on dockertools
Date: Thu, 27 Aug 2020 03:24:14 +0000
Message-ID: <96424.rc478030267@nixpkgs.nixlore.dev>
In-Reply-To: <96424.rc478011826@nixpkgs.nixlore.dev>
References: <96424@nixpkgs.nixlore.dev> <96424.rc478011826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96424#discussion_r478030267
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/dockertools.xml b/doc/builders/images/dockertools.xml
> @@ -12,7 +12,7 @@
>    <title>buildImage</title>
> 
>    <para>
> -   This function is analogous to the <command>docker build</command> command, in that it can be used to build a Docker-compatible repository tarball containing a single image with one or multiple layers. As such, the result is suitable for being loaded in Docker with <command>docker load</command>.
> +   This function is analogous to the <command>docker build</command> command, in that it can be used to build a Docker-compatible repository tarball containing a single image with one or multiple layers. As such, the <literal>*.tar.gz</literal> file of the *result* is suitable for being loaded into the (local) registry with <command>docker load</command>.

The point I was trying to make is that the tars can *not* be directly loaded to a Docker registry... They have to either be imported to a daemon first, then pushed; or the tar has to be processed and then uploaded in layers by a tool like skopeo. (to put this another way, you can *not* `docker push /some/tar.gz docker.io/some/image`).

Importing to the store and pushing/importing to a registry are different things.

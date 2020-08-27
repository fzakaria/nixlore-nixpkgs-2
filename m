From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: fix wording on dockertools
Date: Thu, 27 Aug 2020 03:28:11 +0000
Message-ID: <96424.rc478035662@nixpkgs.nixlore.dev>
In-Reply-To: <96424.rc478011826@nixpkgs.nixlore.dev>
References: <96424@nixpkgs.nixlore.dev> <96424.rc478011826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96424#discussion_r478035662
X-GitHub-Login: samueldr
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

The docs infra is daunting. It is [DocBook](https://docbook.org/docs/), not HTML. As such, some tags that *obviously should work* simply don't exist.

The current change would break the manual build.
```
/build/doc/manual-full.xml:12129:261: error: element "i" not allowed anywhere; 
```
`<para>` can [have the children as documented here](https://tdg.docbook.org/tdg/5.1/para.html#element.db.para.6.6). I'm not sure which is better, possibly `<emphasis>` is the one to use.

From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: fix wording on dockertools
Date: Thu, 27 Aug 2020 03:11:02 +0000
Message-ID: <96424.rc478011826@nixpkgs.nixlore.dev>
In-Reply-To: <96424.patch.4185a80dce72@nixpkgs.nixlore.dev>
References: <96424@nixpkgs.nixlore.dev> <96424.patch.4185a80dce72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96424#discussion_r478011826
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

In the interest of precise wording, it's not an actual registry locally, and loading the `tar.gz` is a different operation that what happens when the image is pushed to an actual registry.

If you use docker tooling, the `docker import ...tar.gz` is separate from the step to push to a registry.

(And in case it's useful to you to know, you can use other tooling to push the image to a registry without having to first import it to the local docker store, might be worth documenting as a separate PR. If you're interested, see here: https://github.com/colemickens/flake-azure/blob/dev/docker/azure-aio/default.nix#L31)

For here, I might just say something like (also changed the wording since the docker instance imported to can vary based on env vars, etc):
```
is suitable for being loaded into a docker instance via <command>docker load ./result</command>.
```

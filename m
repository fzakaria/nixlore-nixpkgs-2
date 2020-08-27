From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: fix #96408
Date: Thu, 27 Aug 2020 02:53:00 +0000
Message-ID: <96421.rc477987475@nixpkgs.nixlore.dev>
In-Reply-To: <96421.rc477957990@nixpkgs.nixlore.dev>
References: <96421@nixpkgs.nixlore.dev> <96421.rc477957990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96421#discussion_r477987475
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/dockertools.xml b/doc/builders/images/dockertools.xml
> @@ -12,7 +12,7 @@
>    <title>buildImage</title>
> 
>    <para>
> -   This function is analogous to the <command>docker build</command> command, in that it can be used to build a Docker-compatible repository tarball containing a single image with one or multiple layers. As such, the result is suitable for being loaded in Docker with <command>docker load</command>.
> +   This function is analogous to the <command>docker build</command> command, in that it can be used to build a Docker-compatible repository tarball containing a single image with one or multiple layers. As such, the <literal>./result/*</literal> is suitable for being loaded in Docker with <command>docker load</command>.

> The output of a dockerTools is a docker image, a .tar.gz. Representing it as ./result/, which implies a directory, is wrong.

I just learned this. This it's inconvenient - a path would be better: https://discourse.nixos.org/t/dockertools-result-not-a-folder/8771

> Additionally, a result is not necessarily a symlink as produced by nix-build. It is a store path, which can be used as inputs to other derivations too. The word result does not need further qualifications as it is just the word, with a well-known definition in the context of Nix builds.

Then it must be _italic_.

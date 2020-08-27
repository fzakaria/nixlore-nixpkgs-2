From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: fix #96408
Date: Thu, 27 Aug 2020 02:31:49 +0000
Message-ID: <96421.rc477957990@nixpkgs.nixlore.dev>
In-Reply-To: <96421.patch.fc8876fc0512@nixpkgs.nixlore.dev>
References: <96421@nixpkgs.nixlore.dev> <96421.patch.fc8876fc0512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96421#discussion_r477957990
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
> +   This function is analogous to the <command>docker build</command> command, in that it can be used to build a Docker-compatible repository tarball containing a single image with one or multiple layers. As such, the <literal>./result/*</literal> is suitable for being loaded in Docker with <command>docker load</command>.

The output of a `dockerTools` is a docker image, a .tar.gz. Representing it as `./result/`, which implies a directory, is wrong.

Additionally, a *result* is not necessarily a symlink as produced by `nix-build`. It is a store path, which can be used as inputs to other derivations too. The word *result* does not need further qualifications as it is just the word, with a well-known definition in the context of Nix builds.

What it might benefit from, if it is possible with the documentation tooling (current or incoming) is a link to a glossary of terms. Though this circles back to the concept that the reference documentation assumes a level of familiarity with Nix.

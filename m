From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: use shallow-clone
Date: Mon, 05 Jun 2023 20:16:09 +0000
Message-ID: <182199.rc1218548617@nixpkgs.nixlore.dev>
In-Reply-To: <182199.patch.742e5665782b@nixpkgs.nixlore.dev>
References: <182199@nixpkgs.nixlore.dev> <182199.patch.742e5665782b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182199#discussion_r1218548617
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/installation/building-nixos.chapter.xml b/nixos/doc/manual/from_md/installation/building-nixos.chapter.xml
> @@ -34,7 +34,9 @@
>    <section xml:id="sec-building-image-instructions">
>      <title>Practical Instructions</title>
>      <programlisting>
> -$ git clone https://github.com/NixOS/nixpkgs.git
> +# a depth of 1 will result in a much faster download and setup of nixpkgs

```suggestion
# The `depth` parameter in Git is used when you want to create a shallow clone of a repository. Shallow clone means downloading less history from the repository, thereby reducing the amount of data that needs to be transferred, which can significantly speed up the cloning process.
# For example, if you use git clone --depth 1, you're asking Git to only pull down one commit worth of historical data. This means you get the latest version of the codebase, but none of the history, which can be useful in cases where the history is large and you don't need it. It's quicker because you're simply downloading less data.
# However, note that this is a trade-off. While you gain speed and save disk space, you lose the repository's history and some functionalities like viewing log history beyond the shallow depth, searching for changes, and certain kinds of advanced Git operations.
```

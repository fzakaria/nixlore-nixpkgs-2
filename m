From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: use shallow-clone
Date: Mon, 24 Oct 2022 12:13:53 +0000
Message-ID: <182199.rc1003241803@nixpkgs.nixlore.dev>
In-Reply-To: <182199.rc1003225393@nixpkgs.nixlore.dev>
References: <182199@nixpkgs.nixlore.dev> <182199.rc1003225393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182199#discussion_r1003241803
X-GitHub-Login: 06kellyjac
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
> +# but if you plan to do more advanced git operations you should consider removing it
> +$ git clone https://github.com/NixOS/nixpkgs.git --depth 1

This specific documentation is for making your own isos & I've seen many people complaining how long clones take. People who don't need `--depth` know they don't need it and the description also helps

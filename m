From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: use shallow-clone
Date: Mon, 24 Oct 2022 11:54:27 +0000
Message-ID: <182199.rc1003225393@nixpkgs.nixlore.dev>
In-Reply-To: <182199.patch.742e5665782b@nixpkgs.nixlore.dev>
References: <182199@nixpkgs.nixlore.dev> <182199.patch.742e5665782b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182199#discussion_r1003225393
X-GitHub-Login: tomfitzhenry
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

I think it's useful to let users know that there's a quicker way to get started, but I wonder how many users would end up intending to use the `--depth` flag.

As an alternative, how about using `<note>` to educate users that they can use the `--depth` flag (perhaps with a link to Git documentation too), and leaving `git clone https://github.com/NixOS/nixpkgs.git` as-is?

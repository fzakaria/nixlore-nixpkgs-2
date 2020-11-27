From: "wiltaylor" <wiltaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Migrated QT doc section to commonmark
Date: Fri, 27 Nov 2020 11:19:36 +0000
Message-ID: <105004.rc531541369@nixpkgs.nixlore.dev>
In-Reply-To: <105004.rc530920788@nixpkgs.nixlore.dev>
References: <105004@nixpkgs.nixlore.dev> <105004.rc530920788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105004#discussion_r531541369
X-GitHub-Login: wiltaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/qt.section.md b/doc/languages-frameworks/qt.section.md
> @@ -0,0 +1,113 @@
> [...]
> +
> +There are primarily two problems which the Qt infrastructure is designed to address: ensuring consistent versioning of all dependencies and finding dependencies at runtime.
> +
> +**Nix expression for a Qt package (default.nix)**
> +
> +```nix
> +{ mkDerivation, lib, qtbase }: #1
> +mkDerivation { #2

Having a bunch of trouble with the docbook tags. pandoc keeps stripping out the outer tags and causes syntax errors with docbook.

I am going to keep looking into it but if anyone has an example of being able to put docbook tags inline I can go off that would be much appreciated.

eg. if I put the following in to the document:
```
### Example buildBowerComponents {#ex-buildBowerComponents}

<programlisting language="nix">
bowerComponents = buildBowerComponents {
  name = "my-web-app";
  generated = ./bower-packages.nix; <co xml:id="ex-buildBowerComponents-1" />
  src = myWebApp; <co xml:id="ex-buildBowerComponents-2" />
};
</programlisting>
```
pandoc generates
```
    <section xml:id="ex-buildBowerComponents">
      <title>Example buildBowerComponents</title>
      bowerComponents = buildBowerComponents { name =
      <quote>my-web-app</quote>; generated = ./bower-packages.nix;
      <co xml:id="ex-buildBowerComponents-1" /> src = myWebApp;
      <co xml:id="ex-buildBowerComponents-2" /> };
      <para>
        In
        <link linkend="ex-buildBowerComponents"><quote>buildBowerComponents</quote>
        example</link> the following arguments are of special
        significance to the function:
      </para>

```
I have tried a bunch of different variations including a whole section but it keeps stripping tags.

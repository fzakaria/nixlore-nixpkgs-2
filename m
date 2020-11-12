From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/manual/stdenv: improve cmake documentation
Date: Thu, 12 Nov 2020 06:45:29 +0000
Message-ID: <103506.rc521872209@nixpkgs.nixlore.dev>
In-Reply-To: <103506.patch.ccf5765381f4@nixpkgs.nixlore.dev>
References: <103506@nixpkgs.nixlore.dev> <103506.patch.ccf5765381f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103506#discussion_r521872209
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.xml b/doc/stdenv/stdenv.xml
> @@ -2111,16 +2111,105 @@ postInstall = ''
> [...]
> +       </varlistentry>
> +       <varlistentry>
> +        <term>
> +         <varname xml:id="cmake-cmakedir">cmakeDir</varname>
> +        </term>
> +        <listitem>
> +         <para>
> +          Set directory which contains the top-level CMakeLists.txt file. Defaults to the parent directory <literal>".."</literal>, otherwise the current directory <literal>"."</literal> if <literal>dontUseCmakeBuildDir</literal> is set to true. For example, if a project has the cmake files located in a top-level source directory called <literal>cmake/</literal>, then you will want to set the value to <literal>../cmake</literal> so that cmake can reference CMakeLists.txt from the build directory.

Outside the scope of this PR, but that's somewhat unexpected... I would have thought that the hook runs something like

```
cmake -S ${cmakeDir:-.} -B build

# Or perhaps
cmake -B build ${cmakeDir:-.}
```

So that the user can always specify the source directory relative to the top-level directory.

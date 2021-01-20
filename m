From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add function argument order convention
Date: Wed, 20 Jan 2021 09:07:58 +0000
Message-ID: <110060.rc560795949@nixpkgs.nixlore.dev>
In-Reply-To: <110060.rc560733506@nixpkgs.nixlore.dev>
References: <110060@nixpkgs.nixlore.dev> <110060.rc560733506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110060#discussion_r560795949
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.xml b/doc/contributing/coding-conventions.xml
> @@ -178,6 +178,12 @@ args.stdenv.mkDerivation (args // {
>  </programlisting>
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     Arguments should be listed in the order they are used, with the

Eh, I'm really not in favour of arbitrary decisions like that. It definitely does matter: code is for humans to read, not just a blob of data to be processed by tools. Ultimately, we're building NixOS to make our lives easier: code formatting is just another aspect of this.

I also think you overestimate how difficult it would be to implement: it's a simple matter of looping through the AST, grabbing bindings as they're used, and skipping duplicates. We'll be wanting to scan through the AST regardless, since it would be good to have a lint for unused arguments.

From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update unstable version naming conventions
Date: Tue, 20 Oct 2020 10:40:06 +0000
Message-ID: <100833.rc508394891@nixpkgs.nixlore.dev>
In-Reply-To: <100833.rc508283775@nixpkgs.nixlore.dev>
References: <100833@nixpkgs.nixlore.dev> <100833.rc508283775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100833#discussion_r508394891
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.xml b/doc/contributing/coding-conventions.xml
> @@ -229,7 +229,12 @@ args.stdenv.mkDerivation (args // {
>      </listitem>
>      <listitem>
>       <para>
> -      If a package is not a release but a commit from a repository, then the version part of the name <emphasis>must</emphasis> be the date of that (fetched) commit. The date <emphasis>must</emphasis> be in <literal>"YYYY-MM-DD"</literal> format. Also append <literal>"unstable"</literal> to the name - e.g., <literal>"pkgname-unstable-2014-09-23"</literal>.
> +      If a package is not a release but a commit from a repository, then the version part of the name <emphasis>must</emphasis> be the date of that (fetched) commit in <literal>"YYYY-MM-DD"</literal> format, followed by <literal>"-unstable"</literal>. For example, <literal>"pkgname-2014-09-23-unstable"</literal>.

> I liked it better at the beginning

Here's one problem with having it at the beginning of the version:

```
builtins.parseDrvName "pname-unstable-2.0"
{ name = "pname-unstable"; version = "2.0"; }
```

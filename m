From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: add derivation to generate bespoke minimal JRE's
Date: Tue, 03 Nov 2020 16:10:20 +0000
Message-ID: <98383.rc516784081@nixpkgs.nixlore.dev>
In-Reply-To: <98383.patch.d4efa08b536d@nixpkgs.nixlore.dev>
References: <98383@nixpkgs.nixlore.dev> <98383.patch.d4efa08b536d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98383#discussion_r516784081
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/java.xml b/doc/languages-frameworks/java.xml
> @@ -43,7 +43,21 @@ installPhase =
>        --add-flags "-cp $out/share/java/foo.jar org.foo.Main"
>    '';
>  </programlisting>
> -  Note the use of <literal>jre</literal>, which is the part of the OpenJDK package that contains the Java Runtime Environment. By using <literal>${jre}/bin/java</literal> instead of <literal>${jdk}/bin/java</literal>, you prevent your package from depending on the JDK at runtime.
> +  Since the introduction of the 'modules' system in Java 9, distributions typically no longer ship with a general-purpose JRE: instead, they allow generating a JRE with only the modules required for your application(s). Because we can't predict what modules will be needed on a general-purpose system, the default <literal>jre</literal> is the full JDK. When building a minimal system/image, you can use the <literal>jre_minimal</literal> derivation to build a JRE with only the modules relevant for you:

```suggestion
  Since the introduction of the Java Platform Module System in Java 9, distributions typically no longer ship with a general-purpose JRE: instead, they allow generating a JRE with only the modules required for your application(s). Because we can't predict what modules will be needed in a generic JRE package, the default <literal>jre</literal> is the full JDK. When building a minimal system/image, you can override the <literal>jre_minimal</literal> package to build a JRE with only the modules relevant for you:
```

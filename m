From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vscode-extensions.contextmapper.context-mapper-?= =?utf-8?q?vscode-extension:_init=E2=80=A6?=
Date: Fri, 10 Mar 2023 16:05:57 +0000
Message-ID: <200386.rc1132566947@nixpkgs.nixlore.dev>
In-Reply-To: <200386@nixpkgs.nixlore.dev>
References: <200386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200386#discussion_r1132566947
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/context-mapper-vscode-extension/fix-jdk-path.patch b/pkgs/applications/editors/vscode/extensions/context-mapper-vscode-extension/fix-jdk-path.patch
> @@ -0,0 +1,13 @@
> [...]
> +index 6b6c98c..67a9fc9 100755
> +--- a/lsp/bin/context-mapper-lsp
> ++++ b/lsp/bin/context-mapper-lsp
> +@@ -82,6 +82,8 @@ esac
> +
> + CLASSPATH=$APP_HOME/lib/context-mapper-lsp-6.6.1.jar:$APP_HOME/lib/context-mapper-dsl-6.6.1.jar:$APP_HOME/lib/org.eclipse.xtext.xbase.ide-2.23.0.jar:$APP_HOME/lib/org.eclipse.xtext.ide-2.23.0.jar:$APP_HOME/lib/org.eclipse.xtext.xbase-2.23.0.jar:$APP_HOME/lib/org.eclipse.xtext.common.types-2.23.0.jar:$APP_HOME/lib/org.eclipse.xtext-2.23.0.jar:$APP_HOME/lib/commons-io-2.6.jar:$APP_HOME/lib/context-map-generator-1.2.1.jar:$APP_HOME/lib/commons-lang3-3.9.jar:$APP_HOME/lib/freemarker-2.3.30.jar:$APP_HOME/lib/service-cutter-library-1.2.1.jar:$APP_HOME/lib/jackson-databind-2.9.9.jar:$APP_HOME/lib/jackson-annotations-2.9.9.jar:$APP_HOME/lib/snakeyaml-1.14.jar:$APP_HOME/lib/org.eclipse.emf.ecore.change-2.14.0.jar:$APP_HOME/lib/org.eclipse.lsp4j-0.9.0.jar:$APP_HOME/lib/org.eclipse.xtext.util-2.23.0.jar:$APP_HOME/lib/org.eclipse.lsp4j.generator-0.9.0.jar:$APP_HOME/lib/org.eclipse.xtend.lib-2.23.0.jar:$APP_HOME/lib/slf4j-log4j12-1.7.28.jar:$APP_HOME/lib/log4j-1.2.17.jar:$APP_HOME/lib/org.eclipse.equinox.common-3.13.0.jar:$APP_HOME/lib/org.eclipse.osgi-3.15.300.jar:$APP_HOME/lib/org.eclipse.emf.ecore.xmi-2.16.0.jar:$APP_HOME/lib/org.eclipse.emf.ecore-2.20.0.jar:$APP_HOME/lib/org.eclipse.emf.common-2.17.0.jar:$APP_HOME/lib/guice-3.0.jar:$APP_HOME/lib/antlr-runtime-3.2.jar:$APP_HOME/lib/jackson-core-2.9.9.jar:$APP_HOME/lib/svgSalamander-1.1.2.jar:$APP_HOME/lib/commons-exec-1.3.jar:$APP_HOME/lib/slf4j-api-1.7.28.jar:$APP_HOME/lib/gs-algo-1.3.jar:$APP_HOME/lib/gs-core-1.3.jar:$APP_HOME/lib/org.eclipse.xtend.lib.macro-2.23.0.jar:$APP_HOME/lib/org.eclipse.xtext.xbase.lib-2.23.0.jar:$APP_HOME/lib/guava-28.1-jre.jar:$APP_HOME/lib/watset-2.1.5.jar:$APP_HOME/lib/org.eclipse.lsp4j.jsonrpc-0.9.0.jar:$APP_HOME/lib/javax.inject-1.jar:$APP_HOME/lib/aopalliance-1.0.jar:$APP_HOME/lib/asm-commons-8.0.1.jar:$APP_HOME/lib/classgraph-4.8.35.jar:$APP_HOME/lib/junit-4.12.jar:$APP_HOME/lib/pherd-1.0.jar:$APP_HOME/lib/mbox2-1.0.jar:$APP_HOME/lib/commons-math-2.1.jar:$APP_HOME/lib/commons-math3-3.6.1.jar:$APP_HOME/lib/jfreechart-1.0.14.jar:$APP_HOME/lib/failureaccess-1.0.1.jar:$APP_HOME/lib/listenablefuture-9999.0-empty-to-avoid-conflict-with-guava.jar:$APP_HOME/lib/jsr305-3.0.2.jar:$APP_HOME/lib/checker-qual-2.8.1.jar:$APP_HOME/lib/error_prone_annotations-2.3.2.jar:$APP_HOME/lib/j2objc-annotations-1.3.jar:$APP_HOME/lib/animal-sniffer-annotations-1.18.jar:$APP_HOME/lib/jgrapht-core-1.4.0.jar:$APP_HOME/lib/gson-2.8.2.jar:$APP_HOME/lib/asm-analysis-8.0.1.jar:$APP_HOME/lib/asm-tree-8.0.1.jar:$APP_HOME/lib/asm-8.0.1.jar:$APP_HOME/lib/hamcrest-core-1.3.jar:$APP_HOME/lib/jcommon-1.0.17.jar:$APP_HOME/lib/xml-apis-1.3.04.jar:$APP_HOME/lib/itext-2.1.5.jar:$APP_HOME/lib/jheaps-0.11.jar:$APP_HOME/lib/bcmail-jdk14-138.jar:$APP_HOME/lib/bcprov-jdk14-138.jar
> +
> ++JAVA_HOME="@jdk11@/lib/openjdk"

I would prefer to use `wrapProgram` here instead.

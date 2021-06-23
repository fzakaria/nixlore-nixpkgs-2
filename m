From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] graalvm: fix graalvm dependencies compilation on darwin
Date: Wed, 23 Jun 2021 14:27:32 +0000
Message-ID: <127882.rc657157721@nixpkgs.nixlore.dev>
In-Reply-To: <127882.patch.e234811bb075@nixpkgs.nixlore.dev>
References: <127882@nixpkgs.nixlore.dev> <127882.patch.e234811bb075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127882#discussion_r657157721
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/clojure-lsp/disable-check-toolchain.patch b/pkgs/development/tools/misc/clojure-lsp/disable-check-toolchain.patch
> @@ -0,0 +1,12 @@
> [...]
> +index ec0e49f..e19a120 100755
> +--- a/graalvm/native-unix-compile.sh
> ++++ b/graalvm/native-unix-compile.sh
> +@@ -17,6 +17,7 @@ CLOJURE_LSP_XMX=${CLOJURE_LSP_XMX:-"-J-Xmx4g"}
> + 
> + args=("-jar" "$CLOJURE_LSP_JAR"
> +       "-H:+ReportExceptionStackTraces"
> ++      "-H:-CheckToolchain"

Hey @babariviere sorry for didn't notice that before, but why this flag is needed? I'm the clojure-lsp maintainer and maybe we could add that flag on clojure-lsp itself if that works for Windows/Mac/Linux, then we don't need this patch :) WDYT?

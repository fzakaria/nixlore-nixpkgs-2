From: "Javier Olaechea" <pirata@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby: document extraConfigPaths option from bundlerEnv
Date: Thu, 14 Sep 2023 14:54:09 +0000
Message-ID: <255128.patch.fbe107fd5c7c@nixpkgs.nixlore.dev>
In-Reply-To: <255128@nixpkgs.nixlore.dev>
References: <255128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255128/commits/fbe107fd5c7ca142f84d2552ef14364f0de2aa7b
X-GitHub-Login: PuercoPop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/ruby.section.md | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/doc/languages-frameworks/ruby.section.md b/doc/languages-frameworks/ruby.section.md
index f1953500fa32..3df43a0f5f23 100644
--- a/doc/languages-frameworks/ruby.section.md
+++ b/doc/languages-frameworks/ruby.section.md
@@ -120,6 +120,16 @@ One common issue that you might have is that you have Ruby 2.6, but also `bundle
 mkShell { buildInputs = [ gems (lowPrio gems.wrappedRuby) ]; }
 ```
 
+Sometimes a Gemfile references other files. Such as `.ruby-version` or vendored gems. When copying the Gemfile to the nix store we need to copy those files alongside. This can be done using `extraConfigPaths`. For example:
+
+```nix
+  gems = bundlerEnv {
+    name = "gems-for-some-project";
+    gemdir = ./.;
+    extraConfigPaths = [ "${./.}/.ruby-version" ];
+  };
+```
+
 ### Gem-specific configurations and workarounds {#gem-specific-configurations-and-workarounds}
 
 In some cases, especially if the gem has native extensions, you might need to modify the way the gem is built.

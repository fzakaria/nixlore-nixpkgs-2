From: "Javier Olaechea" <pirata@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby-modules: Allow the user to specify files the Gemfile depends on
Date: Tue, 12 Sep 2023 03:27:57 +0000
Message-ID: <254658.patch.e14201725f00@nixpkgs.nixlore.dev>
In-Reply-To: <254658@nixpkgs.nixlore.dev>
References: <254658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254658/commits/e14201725f00c5b841f42530ce825caa65262ef3
X-GitHub-Login: PuercoPop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some Gemfiles depend on the presence of other files. ej. Depends on
.ruby-version to be in the same directory to be able to specify the version from
its contents. This is going to be more common now that bundler supports doing so
using keyword argument, ie. `ruby file: '.ruby-version'`.

For those scenarios, allow bundlerEnv to take a list as an extra argument,
gemfileExtraFiles, to specify a list of files to copy alongside the Gemfile,
lockfile and gemset file. That way when the Gemfile is evaluated it will find
the file it expects. If the file is not found the ruby version is unset and when
bundler tries to validate the ruby version [0] it fails the check and the
process aborts. This happens when trying to run a 'binstubed' executable that
is bundled with a gem such as rackup.

Closes #181693

[0]: https://github.com/rubygems/rubygems/blob/4bbefa9c4db32ef857d92af5ee5e8f98813cfc5e/bundler/lib/bundler/definition.rb#L429
---
 pkgs/development/ruby-modules/bundled-common/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ruby-modules/bundled-common/default.nix b/pkgs/development/ruby-modules/bundled-common/default.nix
index 86c885b52dcb..fec84725a68d 100644
--- a/pkgs/development/ruby-modules/bundled-common/default.nix
+++ b/pkgs/development/ruby-modules/bundled-common/default.nix
@@ -23,6 +23,7 @@
 , nativeBuildInputs ? []
 , buildInputs ? []
 , extraConfigPaths ? []
+, gemfileExtraFiles ? []
 , ...
 }@args:
 
@@ -85,6 +86,7 @@ let
     ${maybeCopyAll mainGemName}
     cp ${gemFiles.gemfile} $out/Gemfile || ls -l $out/Gemfile
     cp ${gemFiles.lockfile} $out/Gemfile.lock || ls -l $out/Gemfile.lock
+    cp ${builtins.concatStringsSep " " gemfileExtraFiles} $out
 
     ${lib.concatMapStringsSep "\n" (path: "cp -r ${path} $out/") extraConfigPaths}
   '';

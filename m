From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: 0.45.2 -> 0.46.0
Date: Tue, 27 Oct 2020 05:01:00 +0000
Message-ID: <100043.c716982306@nixpkgs.nixlore.dev>
In-Reply-To: <100043@nixpkgs.nixlore.dev>
References: <100043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100043#issuecomment-716982306
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Is there anything wrong with disabling this test?

the test itself looks ordinary, and I'm not sure why it's failing for you.
could you please give the following a try?
```diff
--- i/pkgs/tools/misc/starship/default.nix
+++ w/pkgs/tools/misc/starship/default.nix
@@ -33,13 +33,14 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "1smz7084ppz79p8migpy0cqp6azf7sixv9ga65l2f3zfna7kbk78";
 
+  cargoParallelTestThreads = false;
+
   checkFlags = [
     "--skip=directory_in_home"
     "--skip=home_directory"
     "--skip=directory_in_root"
     "--skip=truncation_symbol_not_truncated_home"
     "--skip=truncation_symbol_truncated_home"
-    "--skip=folder_with_glide_yaml"
     "--skip=shows_multiple_tfms"
     "--skip=shows_pinned_in_project_below_root_with_global_json"
   ];

```

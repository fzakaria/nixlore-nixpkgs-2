From: "lugeha" <lugeha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.tpm2-pytss
Date: Wed, 30 Aug 2023 04:11:56 +0000
Message-ID: <252023.c1698459541@nixpkgs.nixlore.dev>
In-Reply-To: <252023@nixpkgs.nixlore.dev>
References: <252023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252023#issuecomment-1698459541
X-GitHub-Login: lugeha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the overlay I build isn't working for me either. Not sure where I was that made it work...

``` nix
final: prev: {
  python310 = prev.python310.override {
    packageOverrides = final: prev: {
      tpm2-pytss = prev.tpm2-pytss.overridePythonAttrs (old: {
        patches = [(prev.pkgs.writeText "fortify.patch" ''
--- a/setup.py
+++ b/setup.py
@@ -184,7 +184,7 @@ class type_generator(build_ext):
                 f"unable to find tss2_tpm2_types.h in {pk['include_dirs']}"
             )
         pdata = preprocess_file(
-            header_path, cpp_args=["-D__extension__=", "-D__attribute__(x)="]
+            header_path, cpp_args=["-D_FORTIFY_SOURCE=0", "-D__extension__=", "-D__attribute__(x)="]
         )
         parser = c_parser.CParser()
         ast = parser.parse(pdata, "tss2_tpm2_types.h")
        '')] ++ old.patches;
      });
    };
  };
}
```

From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 2.0.2 -> 2.0.7, eliminate risky alias scheme
Date: Sat, 08 Aug 2020 03:41:23 +0000
Message-ID: <94913.c670818021@nixpkgs.nixlore.dev>
In-Reply-To: <94913@nixpkgs.nixlore.dev>
References: <94913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94913#issuecomment-670818021
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, this seems to cause the `clwrapper.sh` machinery to break, which all looks slightly brittle. Just using `lisp` as the FASL type seems to avoid this, the simplest demonstrable hacky version of which is:
```patch
diff --git a/pkgs/development/lisp-modules/clwrapper/cl-wrapper.sh b/pkgs/development/lisp-modules/clwrapper/cl-wrapper.sh
index 9836bbe5642..08b680c3fdc 100755
--- a/pkgs/development/lisp-modules/clwrapper/cl-wrapper.sh
+++ b/pkgs/development/lisp-modules/clwrapper/cl-wrapper.sh
@@ -123,7 +123,7 @@ eval "$NIX_LISP_PRELAUNCH_HOOK"
 
 if [ -z "$NIX_LISP_SKIP_CODE" ]; then
     "$NIX_LISP_COMMAND" $NIX_LISP_EARLY_OPTIONS \
-	                $NIX_LISP_EXEC_CODE "${NIX_LISP_ASDF_LOAD:-"(load \"$NIX_LISP_ASDF/lib/common-lisp/asdf/build/asdf.$NIX_LISP_FASL_TYPE\")"}" \
+	                $NIX_LISP_EXEC_CODE "${NIX_LISP_ASDF_LOAD:-"(load \"$NIX_LISP_ASDF/lib/common-lisp/asdf/build/asdf.lisp\")"}" \
 	                $NIX_LISP_EXEC_CODE "$NIX_LISP_ASDF_REGISTRY_CODE" \
 	                ${NIX_LISP_FINAL_PARAMETERS[*]:+"${NIX_LISP_FINAL_PARAMETERS[@]}"} \
 	                "$@"
```
Without this, `nix-build -A lispPackage.trivia` fails, but with it it passes. Any idea what's going on here, @7c6f434c?
```
Unhandled SB-INT:SIMPLE-FILE-ERROR in thread #<SB-THREAD:THREAD "main thread" RUNNING
                                                {10008B8083}>:
  Couldn't load
  "/nix/store/35qlvb1dgvcjljh2v7i4m5nzk6abd5bv-cl-wrapper-script/lib/common-lisp/asdf/build/asdf.fasl":
  file does not exist.

Backtrace for: #<SB-THREAD:THREAD "main thread" RUNNING {10008B8083}>
0: (SB-DEBUG::DEBUGGER-DISABLED-HOOK #<SB-INT:SIMPLE-FILE-ERROR "~@<Couldn't load ~S: file does not exist.~@:>" {10015AC663}> #<unused argument> :QUIT T)
1: (SB-DEBUG::RUN-HOOK *INVOKE-DEBUGGER-HOOK* #<SB-INT:SIMPLE-FILE-ERROR "~@<Couldn't load ~S: file does not exist.~@:>" {10015AC663}>)
2: (INVOKE-DEBUGGER #<SB-INT:SIMPLE-FILE-ERROR "~@<Couldn't load ~S: file does not exist.~@:>" {10015AC663}>)
3: (ERROR SB-INT:SIMPLE-FILE-ERROR :PATHNAME "/nix/store/35qlvb1dgvcjljh2v7i4m5nzk6abd5bv-cl-wrapper-script/lib/common-lisp/asdf/build/asdf.fasl" :FORMAT-CONTROL "~@<Couldn't load ~S: file does not exist.~@:>" :FORMAT-ARGUMENTS ("/nix/store/35qlvb1dgvcjljh2v7i4m5nzk6abd5bv-cl-wrapper-script/lib/common-lisp/asdf/build/asdf.fasl"))
4: (LOAD "/nix/store/35qlvb1dgvcjljh2v7i4m5nzk6abd5bv-cl-wrapper-script/lib/common-lisp/asdf/build/asdf.fasl" :VERBOSE NIL :PRINT NIL :IF-DOES-NOT-EXIST T :EXTERNAL-FORMAT :DEFAULT)
5: (SB-INT:SIMPLE-EVAL-IN-LEXENV (LOAD "/nix/store/35qlvb1dgvcjljh2v7i4m5nzk6abd5bv-cl-wrapper-script/lib/common-lisp/asdf/build/asdf.fasl") #<NULL-LEXENV>)
6: (EVAL (LOAD "/nix/store/35qlvb1dgvcjljh2v7i4m5nzk6abd5bv-cl-wrapper-script/lib/common-lisp/asdf/build/asdf.fasl"))
7: (SB-IMPL::PROCESS-EVAL/LOAD-OPTIONS ((:EVAL . "(load \"/nix/store/35qlvb1dgvcjljh2v7i4m5nzk6abd5bv-cl-wrapper-script/lib/common-lisp/asdf/build/asdf.fasl\")") (:EVAL . #<(SIMPLE-ARRAY CHARACTER (273))
  (progn
    (setf asdf:*source-registry-parameter*
      '(:source-registry
        (:tree "/nix/store/nh9ybjfrg3xwjhl79nkqslkppds3scfm-lisp-closer-mop-20191227-git/lib/common-lisp/closer-mop")
    ... {100157848F}>) (:EVAL . #<(SIMPLE-ARRAY CHARACTER (216)) (progn
      (asdf:compile-system :closer-mop)
(asdf:load-system :closer-mop)
(asdf:operate (quote asdf::compile-bundle-op) :closer-mop)
(ignore-errors (asdf:operate (quote asdf::deploy-asd-op) :close... {100157891F}>) (:EVAL . "(quit)") (:QUIT)))
8: (SB-IMPL::TOPLEVEL-INIT)
9: ((FLET SB-UNIX::BODY :IN SAVE-LISP-AND-DIE))
```
The fasl file is indeed absent.

To be clear, I tested this on Darwin, which involved applying #94919 too, but I expect the failure to be the same on Linux.

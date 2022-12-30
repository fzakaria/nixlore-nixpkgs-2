From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] julia2nix: Add options to generate 'flake.nix' and 'shell.nix'
Date: Fri, 30 Dec 2022 17:02:13 +0000
Message-ID: <208379.patch.92ea8440f0f9@nixpkgs.nixlore.dev>
In-Reply-To: <208379@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379/commits/92ea8440f0f9e24f672a628349f55c5c4bb16f9d
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/julia-modules/default.nix   |  20 ++
 pkgs/development/julia-modules/julia2nix.jl  | 238 +++++++++++++++----
 pkgs/development/julia-modules/julia2nix.nix |   2 +-
 3 files changed, 213 insertions(+), 47 deletions(-)

diff --git a/pkgs/development/julia-modules/default.nix b/pkgs/development/julia-modules/default.nix
index 4db569473420..dd81e717161b 100644
--- a/pkgs/development/julia-modules/default.nix
+++ b/pkgs/development/julia-modules/default.nix
@@ -2190,5 +2190,25 @@ with juliaPkgs;
     juliaPath = "595f9476b128877ab5bf73883ff6c8dc8dacfe66";
   }
 
+  {
+    pname = "TextWrap";
+    version = "1.0.1";
+    src = fetchurl {
+      url = "https://pkg.julialang.org/package/b718987f-49a8-5099-9789-dcd902bef87d/9250ef9b01b66667380cf3275b3f7488d0e25faf";
+      name = "julia-bin-1.8.3-TextWrap-1.0.1.tar.gz";
+      sha256 = "6aadf30bb836806a57e3e4c356dcfff9d00ac3011a58e3a0944eaa0587f526a9";
+    };
+  }
+
+  {
+    pname = "ArgParse";
+    version = "1.1.4";
+    src = fetchurl {
+      url = "https://pkg.julialang.org/package/c7e460c6-2fb9-53a9-8c5b-16f535851c63/3102bce13da501c9104df33549f511cd25264d7d";
+      name = "julia-bin-1.8.3-ArgParse-1.1.4.tar.gz";
+      sha256 = "49844c982b493f6751cfae5c23f72fd481ad9ae8da05d93ef4628e8e4dcc3213";
+    };
+    requiredJuliaPackages = [ TextWrap ];
+  }
 
 ]
diff --git a/pkgs/development/julia-modules/julia2nix.jl b/pkgs/development/julia-modules/julia2nix.jl
index 1ee0b6f0c0ef..b375a061b4f3 100644
--- a/pkgs/development/julia-modules/julia2nix.jl
+++ b/pkgs/development/julia-modules/julia2nix.jl
@@ -1,12 +1,16 @@
-# Pure julia USAGE
-#
-# julia -- julia2nix.jl "pkg1" "pkg2" ...
-
 using Pkg
 using Pkg.Artifacts
 using Pkg.Types: PkgError
 using SHA
 using Base.Filesystem: isfile, cp
+using ArgParse
+
+###################################################################
+# Global definitions
+
+const nixpkgs_url = "github:NixOS/nixpkgs/nixpkgs-unstable"
+const flake_file = "flake.nix"
+const shell_file = "shell.nix"
 
 ###################################################################
 # Help functions
@@ -110,53 +114,22 @@ function  artifacts_nix(pkg)
 end
 
 function nix_pkg_defs(pkgs)
-    println("[")
+    result = "["
     for uuid in keys(pkgs)
         haskey(stdlibs, uuid) && continue
         pkg = pkgs[uuid]
         artifact_names, artifact_nixes = artifacts_nix(pkg)
         deps = [artifact_names; collect(keys(filter_stdlib_pkgs(pkg.dependencies)))]
-        println(pkg_nix(pkg.name, pkg.version, uuid, pkg.tree_hash, deps_str(deps)))
+        result = result * "\n" * pkg_nix(pkg.name, pkg.version, uuid, pkg.tree_hash, deps_str(deps))
         for art in artifact_nixes
-            println(art)
+            result = result * "\n" * art
         end
     end
-    println("]")
+    return result * "]"
 end
 
 ###################################################################
-# Main part
-
-function print_usage()
-    println("""
-    julia2nix [-h | --help] [-p | --project project.toml] pkg ...
-
-    Print to stdout a 'nix' list of expressions for packages 'pkg ...'
-    end their dependencies suitable for importing into a nix Julia
-    environment. If the '--project' option is used then produce
-    definitions for the packages in project.toml (inc.  dependencies).
-
-    OPTIONS
-    -h, --help           Print this message
-    -p, --project FILE   Produce definitions for packages in FILE
-                         (a Project.toml file)
-    """)
-end
-
-function main(args = Base.ARGS)
-    if length(args) == 0 || args[1] == "--help" || args[1] == "-h"
-        print_usage()
-        exit(0)
-    elseif length(args) >= 2 && (args[1] == "--project" || args[1] == "-p")
-        if length(args) > 2
-            @warn "Ignoring arguments after $(args[2])"
-        end
-        nix_definitions_from_project_toml(args[2])
-    else
-        nix_definitions_from_pkgs_names(args)
-    end
-    return 0
-end
+# Find packages info
 
 function julia_init()
     popfirst!(DEPOT_PATH)
@@ -176,12 +149,12 @@ function nix_definitions_from_pkgs_names(args)
 
         Pkg.add(pkgs)
         pkgs_deps = Pkg.dependencies()
-        nix_pkg_defs(pkgs_deps)
+        return nix_pkg_defs(pkgs_deps)
     catch e
         if isa(e, PkgError)
-            Base.showerror(Base.stdout, e)
+            Base.showerror(stderr, e)
         else
-            @error "One or more packages or package versions not found."
+            println(stderr, "One or more packages or package versions not found.")
         end
         exit(1)
     end
@@ -202,15 +175,188 @@ function nix_definitions_from_project_toml(ptoml)
             Pkg.activate(ptoml)
         end
         pkgs_deps = Pkg.dependencies()
-        nix_pkg_defs(pkgs_deps)
+        return nix_pkg_defs(pkgs_deps)
     catch e
         if isa(e, PkgError)
-            Base.showerror(Base.stdout, e)
+            Base.showerror(stderr, e)
         else
-            @error "Error processing $(ptoml)."
+            println(stderr, "Error processing $(ptoml).")
         end
         exit(1)
     end
 end
 
+#######################################################################
+# Parse args
+
+function parse_commandline()
+    description = """
+        Generate a 'nix' list of expressions for packages 'pkg...'
+        end their dependencies suitable for importing into a nix Julia
+        environment. If the '--project' option is used then produce
+        definitions for the packages in Project.toml (inc.  dependencies).
+        By default the output is sent to stdout. If the option '-o' is
+        specified then the output is sent to FILE instead. If either
+        the option '--flake' or '--shell' is specified and no '-o' option is
+        given, then the list of packages is included in the 'flake.nix',
+        resp. 'shell.nix' file. If both '-o' and '--flake' (or '--shell')
+        are specified then the list of packages is sent to the specified
+        FILE and imported in in the 'flake.nix' ('shell.nix') file.
+        """
+
+    s = ArgParseSettings(description = description, version = "0.1.0", add_version = true)
+
+    @add_arg_table s begin
+        "--project", "-p"
+        help = "Packages from the Project.toml file"
+        arg_type = String
+        metavar = "Project.toml"
+        "--output", "-o"
+        help = "Output file name."
+        arg_type = String
+        metavar = "FILE"
+        "--function", "-f"
+        help = "Output a function rather than an array (implied by '--flake' and '--shell')"
+        nargs = 0
+        "--flake", "-k"
+        help = "Generate a basic flake.nix file with a 'devShell' with Julia and the requested packages"
+        nargs = 0
+        "--shell", "-s"
+        help = "Generate a shell.nix file with Julia and the requested packages"
+        nargs = 0
+        "pkg"
+        help = "Julia package name"
+        nargs = '*'
+        arg_type = String
+    end
+
+    return parse_args(s)
+end
+
+#######################################################################
+# Generate flake.nix
+
+function nix_function_header()
+    return "{ juliaPkgs, fetchurl }:\n\nwith juliaPkgs;\n\n"
+end
+
+function make_flake(file_name, pkgs)
+    with_file(flake_file, io ->
+        println(io, """
+{
+  inputs.nixpkgs.url = $(nixpkgs_url);
+
+  outputs = { self, nixpkgs }:
+    let
+      supportedSystems = [ "x86_64-linux" "aarch64-linux" ];
+      forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
+      pkgs = forAllSystems (system: nixpkgs.legacyPackages.\${system});
+    in
+    {
+      devShells = forAllSystems (system: {
+        default = pkgs.\${system}.mkShellNoCC {
+          packages = with pkgs.\${system}; [
+            (julia-bin.withPackages
+              (ps: with ps; [ ])
+              $(upstream_pkgs(file_name, pkgs))
+          ];
+        };
+      });
+    };
+}
+"""))
+end
+
+function make_shell(file_name, pkgs)
+    with_file(shell_file, io ->
+        println(io, """
+{ pkgs ? import <nixpkgs> { } }:
+
+pkgs.mkShellNoCC {
+  packages = with pkgs; [
+    (julia-bin.withPackages
+      (ps: with ps; [ ])
+      $(upstream_pkgs(file_name, pkgs))
+  ];
+}
+"""))
+end
+
+function upstream_pkgs(file_name, pkgs)
+    if isnothing(file_name)
+        "(ps: with ps; \n$(pkgs)))"
+    elseif isabspath(file_name)
+        "(ps: import $(file_name) { juliaPkgs = ps; inherit fetchurl; }))"
+    else
+        "(ps: import ./$(file_name) { juliaPkgs = ps; inherit fetchurl; }))"
+    end
+end
+
+#######################################################################
+# Safe IO
+
+function with_file(filename, f)
+    if isnothing(filename)
+        f(stdout)
+    else
+        if isfile(filename)
+            println("File $(filename) exists. Overwrite? ([y]/n)")
+            answer = readline()
+            while answer != "y" && answer != "n" && answer != ""
+                println("Please answer 'y' or 'n'.")
+                answer = readline()
+            end
+            if answer != "y" return end
+        end
+        try
+            open(filename, "w") do io
+                f(io)
+            end
+        catch e
+            showerror(stderr, e)
+        end
+    end
+end
+
+#######################################################################
+# Main
+
+function main()
+    parsed_args = parse_commandline()
+    file_name =  parsed_args["output"] # nothing if not specified
+
+    if parsed_args["flake"] && parsed_args["shell"]
+        println(stderr, "Please use either '--flake' or '--shell'")
+        exit(2)
+    end
+
+    # handle "--project"
+    ptoml = parsed_args["project"] # nothing if not specified
+    pkgs = if isnothing(ptoml)
+        nix_definitions_from_pkgs_names(parsed_args["pkg"])
+    else
+        nix_definitions_from_project_toml(ptoml)
+    end
+
+    if parsed_args["flake"] || parsed_args["shell"]
+        # if no output file is specified, include the list in flake.nix/shell.nix
+        if parsed_args["flake"]
+            make_flake(file_name, pkgs)
+        else
+            make_shell(file_name, pkgs)
+        end
+        # otherwise we generate the output file and import it in flake.nix/shell.nix
+        if !isnothing(file_name)
+            with_file(file_name, io -> println(io, nix_function_header() * pkgs))
+        end
+    else
+        with_file(file_name, io ->
+            if parsed_args["function"]
+                println(io, nix_function_header() * pkgs)
+            else
+                println(io, pkgs)
+            end)
+    end
+end
+
 main()
diff --git a/pkgs/development/julia-modules/julia2nix.nix b/pkgs/development/julia-modules/julia2nix.nix
index 4ec5835ee08f..b21def9ac40f 100644
--- a/pkgs/development/julia-modules/julia2nix.nix
+++ b/pkgs/development/julia-modules/julia2nix.nix
@@ -4,5 +4,5 @@
 
 writeScriptBin "julia2nix"
   ''
-  ${julia}/bin/julia -- ${./julia2nix.jl} "$@"
+  ${julia.withPackages (ps: with ps; [ ArgParse ]) (ps: [ ])}/bin/julia -- ${./julia2nix.jl} "$@"
   ''

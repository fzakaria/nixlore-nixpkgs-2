From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] julia2nix: Init at 20221231
Date: Fri, 30 Dec 2022 17:02:00 +0000
Message-ID: <208379.patch.0f6a870ee308@nixpkgs.nixlore.dev>
In-Reply-To: <208379@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379/commits/0f6a870ee308f2617e824439cbbd3b5bb67705d4
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/julia-modules/julia2nix.jl  | 170 +++++++++++++++++++
 pkgs/development/julia-modules/julia2nix.nix |   8 +
 pkgs/top-level/all-packages.nix              |   2 +
 3 files changed, 180 insertions(+)
 create mode 100644 pkgs/development/julia-modules/julia2nix.jl
 create mode 100644 pkgs/development/julia-modules/julia2nix.nix

diff --git a/pkgs/development/julia-modules/julia2nix.jl b/pkgs/development/julia-modules/julia2nix.jl
new file mode 100644
index 000000000000..cc6466509e95
--- /dev/null
+++ b/pkgs/development/julia-modules/julia2nix.jl
@@ -0,0 +1,170 @@
+# Pure julia USAGE
+#
+# julia -- julia2nix.jl "pkg1" "pkg2" ...
+
+using Pkg
+using Pkg.Artifacts
+using SHA
+
+###################################################################
+# Help functions
+
+stdlibs = Pkg.Types.get_last_stdlibs(Base.VERSION)
+
+function pkg_server()
+    return "https://pkg.julialang.org"
+end
+
+function pkg_url(uuid, tree_hash)
+    return pkg_server() * "/package/$(uuid)/$(tree_hash)"
+end
+
+function pkg_sha256(uuid, tree_hash)
+    path = download(pkg_url(uuid, tree_hash))
+    calc_hash = open(path) do file
+        bytes2hex(sha256(file))
+    end
+    return calc_hash
+end
+
+function deps_str(deps)
+    if isempty(deps)
+        return ""
+    else
+        ds = "[ "
+        for d in deps
+            ds = ds * string(d) * " "
+        end
+        ds = ds * "];"
+        return "requiredJuliaPackages = " * ds
+    end
+end
+
+function pkg_nix(name, version, uuid, tree_hash, deps)
+    server = pkg_server()
+    julia_pname = "julia-bin"
+    julia_version = Base.VERSION
+    # sha256 = "$(pkg_sha256(uuid, tree_hash))";
+    nix = """
+        {
+            pname = "$(name)";
+            version = "$(version)";
+            src = fetchurl {
+                url = "$(pkg_url(uuid, tree_hash))";
+                name = "$(julia_pname)-$(julia_version)-$(name)-$(version).tar.gz";
+                sha256 = "$(pkg_sha256(uuid, tree_hash))";
+            };$(if deps != "" "\n        " * deps else "" end)
+        }
+    """
+    return nix
+end
+
+function filter_stdlib_pkgs(deps::Dict{String, Base.UUID})
+    fdeps = Dict(deps)
+    for name in keys(fdeps)
+        if haskey(stdlibs, fdeps[name])
+            delete!(fdeps, name)
+        end
+    end
+    return fdeps
+end
+
+function  artifacts_nix(pkg)
+    artifacts_toml = joinpath(pkg.source, "Artifacts.toml")
+    artifacts = select_downloadable_artifacts(artifacts_toml)
+    server = pkg_server()
+    julia_pname = "julia-bin"
+    julia_version = Base.VERSION
+    nixes = []
+    artifact_names = []
+    for name in keys(artifacts)
+        artifact = artifacts[name]
+        tree_hash = artifact["git-tree-sha1"]
+        # XXX FIXME: an artifact can have more than 1 download XXX
+        url = artifact["download"][1]["url"]
+        sha256 = artifact["download"][1]["sha256"]
+        artifact_full_name = "$(pkg.name)-$(name)"
+        nix = """
+            {
+                pname = "$(artifact_full_name)";
+                version = "$(pkg.version)";
+                src = fetchurl {
+                    url = "$(url)";
+                    name = "$(julia_pname)-$(julia_version)-$(artifact_full_name)-$(pkg.version).tar.gz";
+                    sha256 = "$(sha256)";
+                };
+                isJuliaArtifact = true;
+                juliaPath = "$(tree_hash)";
+            }
+        """
+        artifact_names = [artifact_names; [artifact_full_name]]
+        nixes = [nixes; [nix]]
+    end
+    return (artifact_names, nixes)
+end
+
+function nix_pkg_defs(pkgs)
+    println("[")
+    for uuid in keys(pkgs)
+        haskey(stdlibs, uuid) && continue
+        pkg = pkgs[uuid]
+        artifact_names, artifact_nixes = artifacts_nix(pkg)
+        deps = [artifact_names; collect(keys(filter_stdlib_pkgs(pkg.dependencies)))]
+        println(pkg_nix(pkg.name, pkg.version, uuid, pkg.tree_hash, deps_str(deps)))
+        for art in artifact_nixes
+            println(art)
+        end
+    end
+    println("]")
+end
+
+###################################################################
+# Main part
+
+function main()
+    pkgs = parse_args()
+    produce_nix_definitions(pkgs)
+end
+
+function print_usage()
+    println("""
+    julia2nix [--help] pkg ...
+
+    Print to stdout a 'nix' list of expressions for packages 'pkg ...' end their
+    dependencies suitable for importing into a nix Julia environment.
+
+    OPTIONS
+    --help  Print this message
+    """)
+end
+
+function parse_args(args = Base.ARGS)
+    if length(args) == 0 || args[1] == "--help"
+        print_usage()
+        exit(0)
+    end
+    pkgs = map(a -> PackageSpec(name = a), Base.ARGS) ::Vector{PackageSpec}
+    return pkgs
+end
+
+function produce_nix_definitions(pkgs)
+    popfirst!(DEPOT_PATH)
+    path = mktempdir(prefix="julia2nix_")
+    pushfirst!(DEPOT_PATH, path)
+    push!(LOAD_PATH, path * "/packages")
+    ENV["JULIA_PKG_PRECOMPILE_AUTO"]=0
+
+    try
+        Pkg.activate(path)
+        Pkg.Registry.add()
+
+        Pkg.add(pkgs)
+        pkgs_deps = Pkg.dependencies()
+        nix_pkg_defs(pkgs_deps)
+    catch
+        @error "One or more packages not found, check the names."
+        exit(1)
+    end
+end
+
+main()
diff --git a/pkgs/development/julia-modules/julia2nix.nix b/pkgs/development/julia-modules/julia2nix.nix
new file mode 100644
index 000000000000..4ec5835ee08f
--- /dev/null
+++ b/pkgs/development/julia-modules/julia2nix.nix
@@ -0,0 +1,8 @@
+{ writeScriptBin
+, julia
+}:
+
+writeScriptBin "julia2nix"
+  ''
+  ${julia}/bin/julia -- ${./julia2nix.jl} "$@"
+  ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1388ce4027f0..2de2e3861a1c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14755,6 +14755,8 @@ with pkgs;
   julia-stable-bin = julia_18-bin;
   julia-bin = julia-stable-bin;
 
+  julia2nix = callPackage ../development/julia-modules/julia2nix.nix { julia = julia-bin; };
+
   jwasm =  callPackage ../development/compilers/jwasm { };
 
   kind2 = callPackage ../development/compilers/kind2 {

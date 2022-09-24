From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microPlugins: init 41 packages
Date: Sat, 24 Sep 2022 01:28:32 +0000
Message-ID: <192680.patch.52d2df7c31a5@nixpkgs.nixlore.dev>
In-Reply-To: <192680@nixpkgs.nixlore.dev>
References: <192680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192680/commits/52d2df7c31a58e2d7647bc482dcc8e36234415eb
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

init microPlugins.acme at 0.0.3
init microPlugins.ag at 1.0.0
init microPlugins.aspell at 1.3.0
init microPlugins.autosave at 0.1.0
init microPlugins.bookmark at 2.2.3
init microPlugins.bounce at 1.1.2
init microPlugins.comment at 1.0.6
init microPlugins.crystal at 1.1.0
init microPlugins.delve at 1.0.3
init microPlugins.detectindent at 1.1.0
init microPlugins.editorconfig at 1.0.0
init microPlugins.emacs_select at 1.0.0
init microPlugins.exec at 1.0.1
init microPlugins.filemanager at 3.5.0
init microPlugins.fish at 0.2.0
init microPlugins.fmt at 3.2.0
init microPlugins.fzf at 1.1.1
init microPlugins.fzfinder at 0.1.0
init microPlugins.go at 2.0.2
init microPlugins.gotham-colors at 1.1.0
init microPlugins.jlabbrev at 1.0.1
init microPlugins.joinLines at 1.1.6
init microPlugins.jump at 0.0.5
init microPlugins.lintertypescript at 1.0.3
init microPlugins.lsp at 0.6.1
init microPlugins.manipulator at 1.4.0
init microPlugins.misspell at 0.2.0
init microPlugins.monokai-dark at 0.1.0
init microPlugins.nordcolors at 1.1.4
init microPlugins.pony at 0.4.0
init microPlugins.prettier at 1.0.0
init microPlugins.quickfix at 2.1.2
init microPlugins.quoter at 1.0.2
init microPlugins.scratch at 1.0.0
init microPlugins.snippets at 0.2.0
init microPlugins.splitterm at 1.0.0
init microPlugins.sunny-day-theme at 0.1.1
init microPlugins.wakatime at 1.0.3
init microPlugins.wc at 1.2.1
init microPlugins.yosyslint at 0.0.3
init microPlugins.zigfmt at 0.1.1
---
 .../editors/micro/plugins/default.nix         |   50 +
 .../editors/micro/plugins/hashes.json         |   88 ++
 .../editors/micro/plugins/licenses.nix        |   26 +
 .../editors/micro/plugins/repos.json          | 1089 +++++++++++++++++
 .../editors/micro/plugins/update.sh           |   79 ++
 pkgs/top-level/all-packages.nix               |    2 +
 6 files changed, 1334 insertions(+)
 create mode 100644 pkgs/applications/editors/micro/plugins/default.nix
 create mode 100644 pkgs/applications/editors/micro/plugins/hashes.json
 create mode 100644 pkgs/applications/editors/micro/plugins/licenses.nix
 create mode 100644 pkgs/applications/editors/micro/plugins/repos.json
 create mode 100755 pkgs/applications/editors/micro/plugins/update.sh

diff --git a/pkgs/applications/editors/micro/plugins/default.nix b/pkgs/applications/editors/micro/plugins/default.nix
new file mode 100644
index 000000000000..5bcf7f4ffdf2
--- /dev/null
+++ b/pkgs/applications/editors/micro/plugins/default.nix
@@ -0,0 +1,50 @@
+{ lib
+, fetchzip
+}:
+
+let
+
+  plugin-repos = builtins.fromJSON (builtins.readFile ./repos.json);
+  url-hashes = builtins.fromJSON (builtins.readFile ./hashes.json);
+  plugin-licenses = import ./licenses.nix lib;
+
+  repo-map = builtins.listToAttrs (builtins.map (repo: {
+    name = repo.Name;
+    value = repo // {
+      version-map = builtins.listToAttrs (builtins.map (version: {
+          name = version.Version;
+          value = version;
+      }) repo.Versions );
+      newest-version = lib.last (lib.naturalSort (map (x: x.Version) repo.Versions));
+    };
+  }) plugin-repos);
+
+in lib.mapAttrs (name: repo:
+
+  let
+    repo-version = repo.version-map.${repo.newest-version};
+  in fetchzip {
+    name = "micro-plugin-${name}-${repo-version.Version}";
+
+    url = repo-version.Url;
+    hash = url-hashes.${repo-version.Url};
+
+    stripRoot = false;
+
+    meta = with lib; {
+      description = repo.Description;
+      longDescription = lib.mdDoc ''
+        ${repo.Description}
+
+        To install, symlink this package to `~/.config/micro/plug/${name}`
+      '';
+      # https://github.com/micro-editor/plugin-channel/issues/86
+      license = plugin-licenses.${name} or null;
+      maintainers = with maintainers; [ pbsds ];
+      platforms = platforms.all;
+    } // lib.optionalAttrs (builtins.hasAttr "Website" repo) {
+      homepage = repo.Website;
+    };
+  }
+
+) repo-map
diff --git a/pkgs/applications/editors/micro/plugins/hashes.json b/pkgs/applications/editors/micro/plugins/hashes.json
new file mode 100644
index 000000000000..8b8aa4c7c454
--- /dev/null
+++ b/pkgs/applications/editors/micro/plugins/hashes.json
@@ -0,0 +1,88 @@
+{
+  "https://github.com/10sr/editorconfig-micro/archive/v0.2.3.zip": "sha256-2kS2A4CfggV/We7NB/UD5LF11+ZdeUVhhVOkSemeYh4=",
+  "https://github.com/10sr/editorconfig-micro/archive/v1.0.0.zip": "sha256-K45xUsFNxB1vkxMbKDd/+PN2ys9uSPgo1Kv5FqkI7uI=",
+  "https://github.com/adamnpeace/micro-wc-plugin/archive/1.2.1.zip": "sha256-m90X+ZsUnlT/ijtYUhAHKuBMCbs9gOpxRYXFA1AEXic=",
+  "https://github.com/AndCake/micro-plugin-lsp/archive/v0.4.1.zip": "sha256-n7qsxj2t+RP950C7VKAd5qKziwDSMoxZpuqw9ZxdW24=",
+  "https://github.com/AndCake/micro-plugin-lsp/archive/v0.4.2.zip": "sha256-VrwJGDKqj6gz6jYhMopyPX/T1KBonS1aZuglOkHf43U=",
+  "https://github.com/AndCake/micro-plugin-lsp/archive/v0.4.3.zip": "sha256-ulea5eTD2nEB5cbB4ayhjJWm5/14A5QWqN1vSAlSjaA=",
+  "https://github.com/AndCake/micro-plugin-lsp/archive/v0.5.0.zip": "sha256-FNv4nvwMtaiqHlQzv+f8b73K4P08GXaav0Josv+A/9o=",
+  "https://github.com/AndCake/micro-plugin-lsp/archive/v0.5.1.zip": "sha256-x09ayxettl/XRRSevEvhbJWn2OC4y9vB4ZDdWoPkiak=",
+  "https://github.com/AndCake/micro-plugin-lsp/archive/v0.5.2.zip": "sha256-O9sdaOyGDIjamY7NYx8Mljm+3eaJ9LqbkTgG0Sn7GrE=",
+  "https://github.com/AndCake/micro-plugin-lsp/archive/v0.5.3.zip": "sha256-GJGSIple5W80reen9peg0GaKmspGmK0r1Za559Czkaw=",
+  "https://github.com/AndCake/micro-plugin-lsp/archive/v0.6.0.zip": "sha256-443LLtWmOb2nJWUfoKtOIBup1oskFkK/OXElem0M5zA=",
+  "https://github.com/AndCake/micro-plugin-lsp/archive/v0.6.1.zip": "sha256-n+G5weIYjvBwgBWp+BLFjw4AxAYOh6M4Mbco7n5mfSA=",
+  "https://github.com/ColinRioux/micro-crystal/archive/1.0.0.zip": "sha256-en+ADObogv8SOArfDy5/eiUMoA0DloaHfNO8tioqIuw=",
+  "https://github.com/deusnefum/micro-bounce/archive/v1.0.0.zip": "sha256-+hJSGEZvaUgX/knuGKs54wPVwxMrxEw7Ho052MT45pA=",
+  "https://github.com/deusnefum/micro-bounce/archive/v1.1.0.zip": "sha256-O70TNzDaAy3DhvqF2AP0bGI1+kPRthr1fq+O0HslNw0=",
+  "https://github.com/deusnefum/micro-bounce/archive/v1.1.1.zip": "sha256-PWi03m/+JeaVJuAmADwGBSgigXVh35egQEkNxA8+qzc=",
+  "https://github.com/deusnefum/micro-bounce/archive/v1.1.2.zip": "sha256-KkQmLTdUWWx/H1HaSt/9LQwTpLEZocg17HGNZS4CLvs=",
+  "https://github.com/deusnefum/micro-quoter/archive/v1.0.1.zip": "sha256-Bl5V0rvoocoLU6GesjR5jlgk9XhG9L6rIjkpvb3sEsM=",
+  "https://github.com/deusnefum/micro-quoter/archive/v1.0.2.zip": "sha256-LVRhNAQwI8elDFdEv3121KzDntuhXqU1luVRyTZjIaA=",
+  "https://github.com/dmaluka/micro-detectindent/archive/v1.1.0.zip": "sha256-octc1DgnY1rvvrUvAuMfOIJInEUcyjbPJ8WZFPZmXAA=",
+  "https://github.com/dwwmmn/micro-sunny-day/archive/0.1.1.zip": "sha256-ARjuE709wawwegT45yF5Rc5DATaGgwCnj9P6Whs5AXg=",
+  "https://github.com/haqk/micro-bookmark/archive/v2.0.0.zip": "sha256-V8AWI9grvCfG94NlhBDbnrkoSbwdV7PqPGg74/moT0g=",
+  "https://github.com/haqk/micro-bookmark/archive/v2.1.1.zip": "sha256-g8wt18tOrjFhXgXBbtfMGZjR8LYaR+0vOgKISnIh+hY=",
+  "https://github.com/haqk/micro-bookmark/archive/v2.2.0.zip": "sha256-cjqQxtHSiiE4jXrxRs8fGN14mjKW0HGZxgddvI9VF5I=",
+  "https://github.com/haqk/micro-bookmark/archive/v2.2.1.zip": "sha256-AsuAB3q8Gp7hwtgzh7BAk9kNVka5zGf6sMWP9JwugaY=",
+  "https://github.com/IBotDEU/exec-plugin/archive/1.0.1.zip": "sha256-PNO9KQD9ux1ExERnKDRYxMjykhIIu3KLUaK4QvfGMk8=",
+  "https://github.com/kesslern/micro-emacs-select/archive/refs/tags/v1.0.0.zip": "sha256-cWZoAvPRfrPgtDexzJnHIt7Si5/fMNCQchTmFDwvM7o=",
+  "https://github.com/KiranWells/micro-nord-tc-colors/archive/v1.0.0.zip": "sha256-GiJhh2MJCl/Q2GMMs0tvVNl1Qr3v0tVnHKVZ/4ToHvg=",
+  "https://github.com/KiranWells/micro-nord-tc-colors/archive/v1.1.4.zip": "sha256-qmxjd16sbEIFJFNbtwB5fy2gkPaWT2oNAQLDStoJM6U=",
+  "https://github.com/Lisiadito/join-lines-plugin/archive/v1.1.6.zip": "sha256-6N2WSVq/+w/ZegVp04LCxfA6F/tkMh0ZaiAbXjq5/nI=",
+  "https://github.com/lukhof/splitterm/archive/v1.0.0.zip": "sha256-FY3wtzWBicteyZCAHlY8Y9vsizqKDUPlWcP8p3aszJE=",
+  "https://github.com/MasFlam/jlabbrev/archive/v1.0.0.zip": "sha256-WgBuxJ8BRydlyT/hwL1wAYvXF5l3BBxLxbsnzclombI=",
+  "https://github.com/MasFlam/jlabbrev/archive/v1.0.1.zip": "sha256-VWKISCr8IWWmDjyxWNZxAPb8xH1SvxjLbiyMnQPoBIk=",
+  "https://github.com/micro-editor/comment-plugin/archive/v1.0.6.zip": "sha256-Dz7/LxrSpJAWoOOXzgCdgj3rKBAbOGo5JBtf6Mfc5LU=",
+  "https://github.com/micro-editor/go-plugin/archive/v1.0.1.zip": "sha256-g8q3N2J9R7jNc7t2EvHCe4mAGt+THuInrP4WvaI0Wnk=",
+  "https://github.com/micro-editor/go-plugin/archive/v2.0.0.zip": "sha256-ydjrCAU7mzK8fE9t9Gu6/DpNE43cgrJhQZpo3qHIuNo=",
+  "https://github.com/micro-editor/go-plugin/archive/v2.0.1.zip": "sha256-pY6AevgBf3GF4bhKxCTLNV8e7Cs1dy1aPy36cDpN1ck=",
+  "https://github.com/micro-editor/go-plugin/archive/v2.0.2.zip": "sha256-nBJyzS/uanzEj3MCb4aXiUoTo3bLQTIbypiHloAIYaE=",
+  "https://github.com/micro-editor/updated-plugins/releases/download/v1.0.0/crystal-1.1.0.zip": "sha256-rTsC5MkukFEucs5/5zdnCpyZdQ/nMwLBt2BykzoyqWI=",
+  "https://github.com/micro-editor/updated-plugins/releases/download/v1.0.0/filemanager-3.5.0.zip": "sha256-mHwPmKsOk9B8SFLqM0llmoipipOYGmNZyVbKLaPjpVw=",
+  "https://github.com/micro-editor/updated-plugins/releases/download/v1.0.0/fish-0.2.0.zip": "sha256-xqCeCljKIpf1kAOhWnU0qdyH/KUZjsDf30na3SqR4S8=",
+  "https://github.com/micro-editor/updated-plugins/releases/download/v1.0.0/fzf-1.1.0.zip": null,
+  "https://github.com/micro-editor/updated-plugins/releases/download/v1.0.0/fzf-1.1.1.zip": "sha256-8/1HdxyQnoLmOVGF8QTtoLJxf6LAfIHL8BeyemXXda0=",
+  "https://github.com/micro-editor/updated-plugins/releases/download/v1.0.0/manipulator-1.4.0.zip": "sha256-XZsw9mnkXmQw//VnOZPgO1M0xHWIQYl1fiUHVZ0dK90=",
+  "https://github.com/micro-editor/updated-plugins/releases/download/v1.0.0/misspell-0.2.0.zip": "sha256-a+G+I5vF3qbv3a1XsSUCNa/0LvKVfq8BpsqLdMhZSHE=",
+  "https://github.com/micro-editor/updated-plugins/releases/download/v1.0.0/pony-0.4.0.zip": "sha256-/nNyU442b3id3y5n4dgSPMqcGr7IA+ecvqydzhGyUo8=",
+  "https://github.com/micro-editor/updated-plugins/releases/download/v1.0.0/snippets-0.2.0.zip": "sha256-zzHPw8JxL3MWC7Mj9lyhgLFSGiAO/7A87qIS7vzg0fs=",
+  "https://github.com/muratovas/micro-fzfinder/archive/v0.1.0.zip": "sha256-jAEDcJYHKqZtDL9dPaa4b8/f7O/ZrFmpROVO+yL2wDg=",
+  "https://github.com/muratovas/micro-yosyslint/archive/v0.0.2.zip": "sha256-N5ceHljc/ZMJJCTvOSGWC5s4YcnFuDWBFnRn9hwY2DE=",
+  "https://github.com/muratovas/micro-yosyslint/archive/v0.0.3.zip": "sha256-swSYPZNi74j++exQXRVdbzg6QnZuY4f0W5rF8dC+CHw=",
+  "https://github.com/NicolaiSoeborg/filemanager-plugin/archive/v2.1.1.zip": "sha256-Cg3Y3at0CuyKIBV7rVN3enZaPeALxN8pvWD/Jk2Euck=",
+  "https://github.com/NicolaiSoeborg/filemanager-plugin/archive/v3.1.0.zip": "sha256-ujb7x2jWAyxdQuhzpp1ZnDDcYU+XMsO+Rm25gnzx7rU=",
+  "https://github.com/NicolaiSoeborg/filemanager-plugin/archive/v3.4.0.zip": "sha256-Va0ADBHHt6tDe4ubvbVVeAVgnWIsLQAItnneu6nc1hE=",
+  "https://github.com/NicolaiSoeborg/manipulator-plugin/archive/v1.3.2.zip": "sha256-7C3WXcMVgE4V8LBx6+906/HuvqcWiKaN8R4aYP1ALE4=",
+  "https://github.com/novln/micro-gotham-colors/archive/1.0.0.zip": "sha256-A+OVu3RX245Uedc+qjmkMW0L+h0IcAPxXBN+htQXQi0=",
+  "https://github.com/novln/micro-gotham-colors/archive/1.1.0.zip": "sha256-iZ8+izg+Wz/a9RW0n2aU69iQ5CecSrICcyXBD4cPTFQ=",
+  "https://github.com/onodera-punpun/micro-fish-plugin/archive/0.1.1.zip": "sha256-kipNQCbYqa6KrHSGmOyzTaCGslzmgEwXnGLgXdUywsA=",
+  "https://github.com/onodera-punpun/micro-misspell-plugin/archive/0.1.0.zip": "sha256-MCwvvoYK5sKldemb669+Mh0ruEtsrGcdKtkQTkdiWLU=",
+  "https://github.com/pennie-quinn/micro-plugin-autosave/archive/master.zip": "sha256-4l0fenb/u1Nu+9X7pPaXfzMdHwANbT0crojX89woWJE=",
+  "https://github.com/priner/micro-aspell-plugin/archive/v1.0.0.zip": "sha256-hp1b0cQi/JmroTKpJeXx9p4ESTTZ56IGDuP7XpffcbY=",
+  "https://github.com/priner/micro-aspell-plugin/archive/v1.1.0.zip": "sha256-i1zJWoDLupOu4k5broGg69mlNlNje6Y27122SQMfBQQ=",
+  "https://github.com/priner/micro-aspell-plugin/archive/v1.2.0.zip": "sha256-7Hq9n/z50zRaEfe8UIraABKVi/5BFveFZmlI+ErVXRI=",
+  "https://github.com/priner/micro-aspell-plugin/archive/v1.2.1.zip": "sha256-TIaknXQZfcGblAiMMScWb1b+ZdRKFrI8VeuQ3dABFA0=",
+  "https://github.com/priner/micro-aspell-plugin/archive/v1.3.0.zip": "sha256-+ep8BiWukd4UoBhpiMrOdB5Hcj/A+YHRm+r/wmNu/38=",
+  "https://github.com/samdmarshall/micro-fzf-plugin/archive/v1.0.5.zip": "sha256-WpEaa4+S6psCnmN2uoTYSk+tJu59IyodJICRXd7kK6A=",
+  "https://github.com/samdmarshall/micro-scratch-plugin/archive/v1.0.0.zip": "sha256-1GZfOJhfavTrCrbc5dfo/emfurzN1LHeB9njIs05+uQ=",
+  "https://github.com/sebkolind/micro-ag/archive/v1.0.0.zip": "sha256-ClkiIFGUd2Ox7dR4qU+94VxrRuA3MA2N0NIcp0VjD9E=",
+  "https://github.com/sebkolind/micro-linter-typescript/archive/v1.0.3.zip": "sha256-7yDZ9B4oE0rkoIFHkhxyRB9/zwPYWKeAaEUk3sGxQks=",
+  "https://github.com/sebkolind/micro-prettier/archive/v1.0.0.zip": "sha256-14hNIL572LxOa29JCQuYKfvbNjFXcpmGxITqhgPv03Q=",
+  "https://github.com/serge-v/micro-delve/archive/v1.0.3.zip": "sha256-xZj9kfvmyI0kfBQb+Dn0mEbwoxsbndzeshAWF9bfXiw=",
+  "https://github.com/serge-v/micro-quickfix/archive/v2.1.2.zip": "sha256-cnIp0rMa2G36rQasOwye1hS3v8TNVSHxnuwu4NEQSdg=",
+  "https://github.com/squeek502/micro-zigfmt/archive/v0.1.0.zip": "sha256-SkV+YVWV38odXqAtX2UNNrl65tfL40zCX1/u6d7gLhM=",
+  "https://github.com/squeek502/micro-zigfmt/archive/v0.1.1.zip": "sha256-mZ7Po2tcUU1NuFbC0uh8AxdcR276FBiG7XWPGvBIvng=",
+  "https://github.com/sum01/fmt-micro/archive/v3.2.0.zip": "sha256-LIrdso5H5BZpsJ7tTEUXpJeVfxiziJXlJc9NMc01uI8=",
+  "https://github.com/terokarvinen/micro-jump/archive/v0.0.4.zip": "sha256-9eY6Yk5mj70ButoVhI5z0gFRaFY+/X9XhE8YaWrL54Y=",
+  "https://github.com/theodus/micro-monokai-dark/archive/0.1.0.zip": "sha256-Qhx4ZqwrLkCxhJ05XdF/jdMIISLqQ/Is4xIvSNWOMGM=",
+  "https://github.com/theodus/micro-pony-plugin/archive/0.3.0.zip": "sha256-H/rgZLL19bKCI/KgqhYLWXAtS9Z+YkLPLNzRWJc9Cb4=",
+  "https://github.com/tommyshem/micro-snippets-plugin/archive/v0.1.2.zip": null,
+  "https://github.com/tommyshem/micro-snippets-plugin/archive/v0.1.4.zip": null,
+  "https://github.com/wakatime/micro-wakatime/archive/1.0.0.zip": "sha256-/Po8BxtlGe2tRmaXv58meWXTx0OPlaKGTzqdQqV4aD8=",
+  "https://github.com/wakatime/micro-wakatime/archive/1.0.1.zip": "sha256-KcZ8dupUUvGx5VoHd0uAvcfXjiDUYeizyr1F4vnem1w=",
+  "https://github.com/wakatime/micro-wakatime/archive/1.0.2.zip": "sha256-eF2De3/t34HpMw02GPtgg3X2dTcAxYFcVCfvTLA/4oo=",
+  "https://github.com/wakatime/micro-wakatime/archive/1.0.3.zip": "sha256-9lzXPl9Lma5lvVxLSRqT4ZqdFe7XL4rP2M+Cm3NEwow=",
+  "https://github.com/xxuejie/micro-acme/archive/v0.0.1.zip": "sha256-IDe1wLpmU33m3hsExFPmGWXCkUWnwdBCHKliSq7kOaY=",
+  "https://github.com/xxuejie/micro-acme/archive/v0.0.2.zip": "sha256-vo7d5Bz7ryfMKpW2Hk/7t4OkPTJywfxUpNp/GSksWN8=",
+  "https://github.com/xxuejie/micro-acme/archive/v0.0.3.zip": "sha256-KeFVVWgSOW7h5YM7dgzD8HxAw7JN/IArsN5PgBR2jzA="
+}
diff --git a/pkgs/applications/editors/micro/plugins/licenses.nix b/pkgs/applications/editors/micro/plugins/licenses.nix
new file mode 100644
index 000000000000..c37006979f62
--- /dev/null
+++ b/pkgs/applications/editors/micro/plugins/licenses.nix
@@ -0,0 +1,26 @@
+# This is manually maintained
+# https://github.com/micro-editor/plugin-channel/issues/86
+lib: with lib.licenses; {
+  acme = mit;
+  ag = mit;
+  aspell = mit;
+  crystal = mit;
+  delve = mit;
+  editorconfig = mit;
+  exec = mit;
+  filemanager = mit;
+  fmt = gpl3;
+  fzf = bsd3;
+  fzfinder = mit;
+  jlabbrev = mit;
+  jump = mit;
+  lintertypescript = mit;
+  lsp = mit;
+  manipulator = mit;
+  nordcolors = mit;
+  prettier = mit;
+  quickfix = mit;
+  wc = mit;
+  yosyslint = mit;
+  zigfmt = unlicense;
+}
diff --git a/pkgs/applications/editors/micro/plugins/repos.json b/pkgs/applications/editors/micro/plugins/repos.json
new file mode 100644
index 000000000000..fb0887916e61
--- /dev/null
+++ b/pkgs/applications/editors/micro/plugins/repos.json
@@ -0,0 +1,1089 @@
+[
+  {
+    "Name": "lsp",
+    "Description": "Generic LSP Client for Micro",
+    "Website": "https://github.com/AndCake/micro-plugin-lsp",
+    "Tags": [
+      "lsp"
+    ],
+    "Versions": [
+      {
+        "Version": "0.4.1",
+        "Url": "https://github.com/AndCake/micro-plugin-lsp/archive/v0.4.1.zip",
+        "Require": {
+          "micro": ">=2.0.10"
+        }
+      },
+      {
+        "Version": "0.4.2",
+        "Url": "https://github.com/AndCake/micro-plugin-lsp/archive/v0.4.2.zip",
+        "Require": {
+          "micro": ">=2.0.8"
+        }
+      },
+      {
+        "Version": "0.4.3",
+        "Url": "https://github.com/AndCake/micro-plugin-lsp/archive/v0.4.3.zip",
+        "Require": {
+          "micro": ">=2.0.8"
+        }
+      },
+      {
+        "Version": "0.5.0",
+        "Url": "https://github.com/AndCake/micro-plugin-lsp/archive/v0.5.0.zip",
+        "Require": {
+          "micro": ">=2.0.8"
+        }
+      },
+      {
+        "Version": "0.5.1",
+        "Url": "https://github.com/AndCake/micro-plugin-lsp/archive/v0.5.1.zip",
+        "Require": {
+          "micro": ">=2.0.8"
+        }
+      },
+      {
+        "Version": "0.5.2",
+        "Url": "https://github.com/AndCake/micro-plugin-lsp/archive/v0.5.2.zip",
+        "Require": {
+          "micro": ">=2.0.8"
+        }
+      },
+      {
+        "Version": "0.5.3",
+        "Url": "https://github.com/AndCake/micro-plugin-lsp/archive/v0.5.3.zip",
+        "Require": {
+          "micro": ">=2.0.8"
+        }
+      },
+      {
+        "Version": "0.6.0",
+        "Url": "https://github.com/AndCake/micro-plugin-lsp/archive/v0.6.0.zip",
+        "Require": {
+          "micro": ">=2.0.8"
+        }
+      },
+      {
+        "Version": "0.6.1",
+        "Url": "https://github.com/AndCake/micro-plugin-lsp/archive/v0.6.1.zip",
+        "Require": {
+          "micro": ">=2.0.8"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "editorconfig",
+    "Description": "EditorConfig plugin for micro",
+    "Tags": [
+      "editorconfig",
+      "utility",
+      "format"
+    ],
+    "Website": "https://github.com/10sr/editorconfig-micro",
+    "Versions": [
+      {
+        "Version": "1.0.0",
+        "Url": "https://github.com/10sr/editorconfig-micro/archive/v1.0.0.zip",
+        "Require": {
+          "micro": ">=2.0.1"
+        }
+      },
+      {
+        "Version": "0.2.3",
+        "Url": "https://github.com/10sr/editorconfig-micro/archive/v0.2.3.zip",
+        "Require": {
+          "micro": ">=1.3.2 <2.0.0"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "bounce",
+    "Description": "plugin to add nano-style 'smart home' and bounce cursor between matching brackets",
+    "Tags": [
+      "bounce",
+      "smarthome"
+    ],
+    "Versions": [
+      {
+        "Version": "1.1.2",
+        "Url": "https://github.com/deusnefum/micro-bounce/archive/v1.1.2.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      },
+      {
+        "Version": "1.1.1",
+        "Url": "https://github.com/deusnefum/micro-bounce/archive/v1.1.1.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      },
+      {
+        "Version": "1.1.0",
+        "Url": "https://github.com/deusnefum/micro-bounce/archive/v1.1.0.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      },
+      {
+        "Version": "1.0.0",
+        "Url": "https://github.com/deusnefum/micro-bounce/archive/v1.0.0.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "quoter",
+    "Description": "plugin to add quotes or brackets around a text selection.",
+    "Tags": [
+      "quote",
+      "autosurround"
+    ],
+    "Versions": [
+      {
+        "Version": "1.0.2",
+        "Url": "https://github.com/deusnefum/micro-quoter/archive/v1.0.2.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      },
+      {
+        "Version": "1.0.1",
+        "Url": "https://github.com/deusnefum/micro-quoter/archive/v1.0.1.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "sunny-day-theme",
+    "Description": "A color theme with muddy tones against a light yellow background.",
+    "Tags": [
+      "sunny-day",
+      "colors",
+      "color",
+      "themes",
+      "theme",
+      "colorschemes",
+      "colorscheme",
+      "light"
+    ],
+    "Versions": [
+      {
+        "Version": "0.1.1",
+        "Url": "https://github.com/dwwmmn/micro-sunny-day/archive/0.1.1.zip",
+        "Require": {
+          "micro": ">=1.1.3"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "detectindent",
+    "Description": "Automatically detect indentation settings",
+    "Tags": [
+      "indent",
+      "detect"
+    ],
+    "Versions": [
+      {
+        "Version": "1.1.0",
+        "Url": "https://github.com/dmaluka/micro-detectindent/archive/v1.1.0.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "bookmark",
+    "Description": "Bookmark lines to quickly jump between saved positions",
+    "Tags": [
+      "bookmark"
+    ],
+    "Website": "https://github.com/haqk/micro-bookmark",
+    "Versions": [
+      {
+        "Version": "2.2.3",
+        "Url": "https://github.com/haqk/micro-bookmark/archive/v2.2.1.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      },
+      {
+        "Version": "2.2.2",
+        "Url": "https://github.com/haqk/micro-bookmark/archive/v2.2.1.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      },
+      {
+        "Version": "2.2.1",
+        "Url": "https://github.com/haqk/micro-bookmark/archive/v2.2.1.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      },
+      {
+        "Version": "2.2.0",
+        "Url": "https://github.com/haqk/micro-bookmark/archive/v2.2.0.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      },
+      {
+        "Version": "2.1.1",
+        "Url": "https://github.com/haqk/micro-bookmark/archive/v2.1.1.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      },
+      {
+        "Version": "2.0.0",
+        "Url": "https://github.com/haqk/micro-bookmark/archive/v2.0.0.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "exec",
+    "Description": "Exec is a plugin for micro that can run the code you edit and show the results directly in the editor.",
+    "Tags": [
+      "exec",
+      "run"
+    ],
+    "Versions": [
+      {
+        "Version": "1.0.1",
+        "Url": "https://github.com/IBotDEU/exec-plugin/archive/1.0.1.zip",
+        "Require": {
+          "micro": ">=1.0.3"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "nordcolors",
+    "Description": "A color palette based on the Nord colorscheme",
+    "Tags": [
+      "nord",
+      "color",
+      "truecolor",
+      "16"
+    ],
+    "Website": "https://github.com/KiranWells/micro-nord-tc-colors/",
+    "Versions": [
+      {
+        "Version": "1.1.4",
+        "Url": "https://github.com/KiranWells/micro-nord-tc-colors/archive/v1.1.4.zip",
+        "Require": {
+          "micro": ">=1.1.3"
+        }
+      },
+      {
+        "Version": "1.0.0",
+        "Url": "https://github.com/KiranWells/micro-nord-tc-colors/archive/v1.0.0.zip",
+        "Require": {
+          "micro": ">=1.1.3"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "emacs_select",
+    "Description": "add emacs-like selection",
+    "Tags": [
+      "select",
+      "emacs"
+    ],
+    "Versions": [
+      {
+        "Version": "1.0.0",
+        "Url": "https://github.com/kesslern/micro-emacs-select/archive/refs/tags/v1.0.0.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "joinLines",
+    "Description": "Plugin to join selected lines or join the following line with the current one",
+    "Tags": [
+      "join lines"
+    ],
+    "Versions": [
+      {
+        "Version": "1.1.6",
+        "Url": "https://github.com/Lisiadito/join-lines-plugin/archive/v1.1.6.zip",
+        "Require": {
+          "micro": ">=2.0.4"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "splitterm",
+    "Description": "Run file or selection of a interpreted language directly in micro",
+    "Tags": [
+      "interpreter",
+      "terminal",
+      "bash",
+      "perl",
+      "python"
+    ],
+    "Website": "https://github.com/lukhof/splitterm",
+    "Versions": [
+      {
+        "Version": "1.0.0",
+        "Url": "https://github.com/lukhof/splitterm/archive/v1.0.0.zip",
+        "Require": {
+          "micro": ">=2.0.10"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "jlabbrev",
+    "Description": "Julia backslash abbreviations in micro",
+    "Website": "https://github.com/MasFlam/jlabbrev",
+    "Tags": [
+      "julia",
+      "util"
+    ],
+    "Versions": [
+      {
+        "Version": "1.0.0",
+        "Url": "https://github.com/MasFlam/jlabbrev/archive/v1.0.0.zip",
+        "Require": {
+          "micro": ">=2.0"
+        }
+      },
+      {
+        "Version": "1.0.1",
+        "Url": "https://github.com/MasFlam/jlabbrev/archive/v1.0.1.zip",
+        "Require": {
+          "micro": ">=2.0"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "comment",
+    "Description": "Plugin to auto comment or uncomment lines",
+    "Tags": [
+      "comment",
+      "uncomment"
+    ],
+    "Versions": [
+      {
+        "Version": "1.0.6",
+        "Url": "https://github.com/micro-editor/comment-plugin/archive/v1.0.6.zip",
+        "Require": {
+          "micro": ">=1.1.0 <2.0.0"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "go",
+    "Description": "Go language support (gofmt and goimports)",
+    "Tags": [
+      "go",
+      "golang"
+    ],
+    "Website": "https://github.com/micro-editor/go-plugin",
+    "Versions": [
+      {
+        "Version": "2.0.2",
+        "Url": "https://github.com/micro-editor/go-plugin/archive/v2.0.2.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      },
+      {
+        "Version": "2.0.1",
+        "Url": "https://github.com/micro-editor/go-plugin/archive/v2.0.1.zip",
+        "Require": {
+          "micro": ">=2.0.0-1"
+        }
+      },
+      {
+        "Version": "2.0.0",
+        "Url": "https://github.com/micro-editor/go-plugin/archive/v2.0.0.zip",
+        "Require": {
+          "micro": ">=2.0.0-1"
+        }
+      },
+      {
+        "Version": "1.0.1",
+        "Url": "https://github.com/micro-editor/go-plugin/archive/v1.0.1.zip",
+        "Require": {
+          "micro": ">=1.0.3 <2.0.0-1"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "filemanager",
+    "Description": "File manager for Micro",
+    "Tags": [
+      "filetree",
+      "filemanager",
+      "file",
+      "manager"
+    ],
+    "Website": "",
+    "Versions": [
+      {
+        "Version": "2.1.1",
+        "Url": "https://github.com/NicolaiSoeborg/filemanager-plugin/archive/v2.1.1.zip",
+        "Require": {
+          "micro": ">=1.3.2"
+        }
+      },
+      {
+        "Version": "3.1.0",
+        "Url": "https://github.com/NicolaiSoeborg/filemanager-plugin/archive/v3.1.0.zip",
+        "Require": {
+          "micro": ">=1.3.5"
+        }
+      },
+      {
+        "Version": "3.4.0",
+        "Url": "https://github.com/NicolaiSoeborg/filemanager-plugin/archive/v3.4.0.zip",
+        "Require": {
+          "micro": ">=1.4.1"
+        }
+      },
+      {
+        "Version": "3.5.0",
+        "Url": "https://github.com/micro-editor/updated-plugins/releases/download/v1.0.0/filemanager-3.5.0.zip",
+        "Require": {
+          "micro": ">=2.0.0-1"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "manipulator",
+    "Description": "Plugin to do various kind of modifications to text in Micro",
+    "Website": "https://github.com/NicolaiSoeborg/manipulator-plugin",
+    "Tags": [
+      "text",
+      "manipulation",
+      "base64",
+      "rot13",
+      "bracket",
+      "Capital",
+      "uppercase",
+      "lowercase"
+    ],
+    "Versions": [
+      {
+        "Version": "1.4.0",
+        "Url": "https://github.com/micro-editor/updated-plugins/releases/download/v1.0.0/manipulator-1.4.0.zip",
+        "Require": {
+          "micro": ">=2.0.0-1"
+        }
+      },
+      {
+        "Version": "1.3.2",
+        "Url": "https://github.com/NicolaiSoeborg/manipulator-plugin/archive/v1.3.2.zip",
+        "Require": {
+          "micro": ">=1.0.0"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "fzf",
+    "Description": "adds support to opening files via fzf",
+    "Website": "https://github.com/samdmarshall/micro-fzf-plugin",
+    "Tags": [
+      "fzf"
+    ],
+    "Versions": [
+      {
+        "Version": "1.1.1",
+        "Url": "https://github.com/micro-editor/updated-plugins/releases/download/v1.0.0/fzf-1.1.1.zip",
+        "Require": {
+          "micro": ">=2.0.0-1"
+        }
+      },
+      {
+        "Version": "1.1.0",
+        "Url": "https://github.com/micro-editor/updated-plugins/releases/download/v1.0.0/fzf-1.1.0.zip",
+        "Require": {
+          "micro": ">=2.0.0-1"
+        }
+      },
+      {
+        "Version": "1.0.5",
+        "Url": "https://github.com/samdmarshall/micro-fzf-plugin/archive/v1.0.5.zip",
+        "Require": {
+          "micro": ">=1.1.2"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "crystal",
+    "Description": "adds helpful crystal tools",
+    "Tags": [
+      "crystal-lang",
+      "crystal"
+    ],
+    "Website": "https://github.com/ColinRioux/micro-crystal",
+    "Versions": [
+      {
+        "Version": "1.1.0",
+        "Url": "https://github.com/micro-editor/updated-plugins/releases/download/v1.0.0/crystal-1.1.0.zip",
+        "Require": {
+          "micro": ">=2.0.0-1"
+        }
+      },
+      {
+        "Version": "1.0.0",
+        "Url": "https://github.com/ColinRioux/micro-crystal/archive/1.0.0.zip",
+        "Require": {
+          "micro": ">=1.0.3"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "fish",
+    "Description": "plugin to make scripting in fish more pleasant",
+    "Tags": [
+      "fish"
+    ],
+    "Website": "https://github.com/onodera-punpun/micro-fish-plugin",
+    "Versions": [
+      {
+        "Version": "0.2.0",
+        "Url": "https://github.com/micro-editor/updated-plugins/releases/download/v1.0.0/fish-0.2.0.zip",
+        "Require": {
+          "micro": ">=2.0.0-1"
+        }
+      },
+      {
+        "Version": "0.1.1",
+        "Url": "https://github.com/onodera-punpun/micro-fish-plugin/archive/0.1.1.zip",
+        "Require": {
+          "micro": ">=1.0.3"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "misspell",
+    "Description": "plugin that corrects commonly misspelled words",
+    "Tags": [
+      "spell",
+      "check",
+      "misspell"
+    ],
+    "Website": "https://github.com/onodera-punpun/micro-misspell-plugin",
+    "Versions": [
+      {
+        "Version": "0.2.0",
+        "Url": "https://github.com/micro-editor/updated-plugins/releases/download/v1.0.0/misspell-0.2.0.zip",
+        "Require": {
+          "micro": ">=2.0.0-1"
+        }
+      },
+      {
+        "Version": "0.1.0",
+        "Url": "https://github.com/onodera-punpun/micro-misspell-plugin/archive/0.1.0.zip",
+        "Require": {
+          "micro": ">=1.0.3"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "pony",
+    "Description": "plugin for the Pony Programming Language",
+    "Website": "https://github.com/Theodus/micro-pony-plugin",
+    "Tags": [
+      "pony"
+    ],
+    "Versions": [
+      {
+        "Version": "0.4.0",
+        "Url": "https://github.com/micro-editor/updated-plugins/releases/download/v1.0.0/pony-0.4.0.zip",
+        "Require": {
+          "micro": ">=2.0.0-1"
+        }
+      },
+      {
+        "Version": "0.3.0",
+        "Url": "https://github.com/theodus/micro-pony-plugin/archive/0.3.0.zip",
+        "Require": {
+          "micro": ">=1.1.3"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "snippets",
+    "Description": "plugin to insert language specific code snippets.",
+    "Website": "https://github.com/micro-editor/updated-plugins/tree/master/micro-snippets-plugin",
+    "Tags": [
+      "snippet"
+    ],
+    "Versions": [
+      {
+        "Version": "0.2.0",
+        "Url": "https://github.com/micro-editor/updated-plugins/releases/download/v1.0.0/snippets-0.2.0.zip",
+        "Require": {
+          "micro": ">=2.0.0-1"
+        }
+      },
+      {
+        "Version": "0.1.4",
+        "Url": "https://github.com/tommyshem/micro-snippets-plugin/archive/v0.1.4.zip",
+        "Require": {
+          "micro": ">=1.3.4"
+        }
+      },
+      {
+        "Version": "0.1.2",
+        "Url": "https://github.com/tommyshem/micro-snippets-plugin/archive/v0.1.2.zip",
+        "Require": {
+          "micro": ">1.0.3 <1.3.4"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "wc",
+    "Description": "Plugin to count words/characters in micro",
+    "Tags": [
+      "wc",
+      "word",
+      "character",
+      "count"
+    ],
+    "Versions": [
+      {
+        "Version": "1.2.1",
+        "Url": "https://github.com/adamnpeace/micro-wc-plugin/archive/1.2.1.zip",
+        "Require": {
+          "micro": ">=1.1.0"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "fzfinder",
+    "Description": "The plugin allows you to integrate fzf to select and search for your project files.",
+    "Tags": [
+      "fzf",
+      "finder",
+      "file",
+      "menu"
+    ],
+    "Website": "https://github.com/muratovas/micro-fzfinder",
+    "Versions": [
+      {
+        "Version": "0.1.0",
+        "Url": "https://github.com/muratovas/micro-fzfinder/archive/v0.1.0.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "yosyslint",
+    "Description": "Plugin for checking the syntax of the Verilog language. Based on yosys.",
+    "Tags": [
+      "yosys",
+      "lint",
+      "verilog"
+    ],
+    "Website": "https://github.com/muratovas/micro-yosyslint",
+    "Versions": [
+      {
+        "Version": "0.0.3",
+        "Url": "https://github.com/muratovas/micro-yosyslint/archive/v0.0.3.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      },
+      {
+        "Version": "0.0.2",
+        "Url": "https://github.com/muratovas/micro-yosyslint/archive/v0.0.2.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "gotham-colors",
+    "Description": "A very dark colorscheme",
+    "Tags": [
+      "gotham",
+      "colors",
+      "color",
+      "themes",
+      "theme",
+      "colorschemes",
+      "colorscheme",
+      "dark"
+    ],
+    "Versions": [
+      {
+        "Version": "1.0.0",
+        "Url": "https://github.com/novln/micro-gotham-colors/archive/1.0.0.zip",
+        "Require": {
+          "micro": ">=1.1.3"
+        }
+      },
+      {
+        "Version": "1.1.0",
+        "Url": "https://github.com/novln/micro-gotham-colors/archive/1.1.0.zip",
+        "Require": {
+          "micro": ">=1.1.3"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "autosave",
+    "Description": "plugin to replace the default autosave feature",
+    "Tags": [
+      "autosave"
+    ],
+    "Versions": [
+      {
+        "Version": "0.1.0",
+        "Url": "https://github.com/pennie-quinn/micro-plugin-autosave/archive/master.zip",
+        "Require": {
+          "micro": ">=1.0.3"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "aspell",
+    "Description": "Spellchecking with Aspell",
+    "Tags": [
+      "spellchecking",
+      "spelling",
+      "aspell",
+      "spellchecker"
+    ],
+    "Website": "https://github.com/priner/micro-aspell-plugin",
+    "Versions": [
+      {
+        "Version": "1.3.0",
+        "Url": "https://github.com/priner/micro-aspell-plugin/archive/v1.3.0.zip",
+        "Require": {
+          "micro": ">=2.0.7"
+        }
+      },
+      {
+        "Version": "1.2.1",
+        "Url": "https://github.com/priner/micro-aspell-plugin/archive/v1.2.1.zip",
+        "Require": {
+          "micro": ">=2.0.7"
+        }
+      },
+      {
+        "Version": "1.2.0",
+        "Url": "https://github.com/priner/micro-aspell-plugin/archive/v1.2.0.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      },
+      {
+        "Version": "1.1.0",
+        "Url": "https://github.com/priner/micro-aspell-plugin/archive/v1.1.0.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      },
+      {
+        "Version": "1.0.0",
+        "Url": "https://github.com/priner/micro-aspell-plugin/archive/v1.0.0.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "scratch",
+    "Description": "gives access to a function to create temporary buffers",
+    "Tags": [
+      "scratch"
+    ],
+    "Versions": [
+      {
+        "Version": "1.0.0",
+        "Url": "https://github.com/samdmarshall/micro-scratch-plugin/archive/v1.0.0.zip",
+        "Require": {
+          "micro": ">=1.1.2"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "ag",
+    "Description": "A search plugin using ag",
+    "Website": "https://github.com/sebkolind/micro-ag",
+    "Tags": [
+      "searching",
+      "ag"
+    ],
+    "Versions": [
+      {
+        "Version": "1.0.0",
+        "Url": "https://github.com/sebkolind/micro-ag/archive/v1.0.0.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "lintertypescript",
+    "Description": "A linter for Typescript (.ts & .tsx) using tsc",
+    "Website": "https://github.com/sebkolind/micro-linter-typescript",
+    "Tags": [
+      "linting",
+      "typescript"
+    ],
+    "Versions": [
+      {
+        "Version": "1.0.3",
+        "Url": "https://github.com/sebkolind/micro-linter-typescript/archive/v1.0.3.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "prettier",
+    "Description": "A Prettier plugin",
+    "Website": "https://github.com/sebkolind/micro-prettier",
+    "Tags": [
+      "formatting",
+      "prettier"
+    ],
+    "Versions": [
+      {
+        "Version": "1.0.0",
+        "Url": "https://github.com/sebkolind/micro-prettier/archive/v1.0.0.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "delve",
+    "Description": "Plugin to integrate delve golang debugger.",
+    "Tags": [
+      "delve",
+      "debug"
+    ],
+    "Website": "https://github.com/serge-v/micro-delve",
+    "Versions": [
+      {
+        "Version": "1.0.3",
+        "Url": "https://github.com/serge-v/micro-delve/archive/v1.0.3.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "quickfix",
+    "Description": "Plugin to speedup the edit-make-edit development cycle.",
+    "Tags": [
+      "quickfix"
+    ],
+    "Website": "https://github.com/serge-v/micro-quickfix",
+    "Versions": [
+      {
+        "Version": "2.1.2",
+        "Url": "https://github.com/serge-v/micro-quickfix/archive/v2.1.2.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "zigfmt",
+    "Description": "zig fmt on save and zig fmt --check linter support",
+    "Tags": [
+      "zig",
+      "ziglang"
+    ],
+    "Website": "https://github.com/squeek502/micro-zigfmt",
+    "Versions": [
+      {
+        "Version": "0.1.1",
+        "Url": "https://github.com/squeek502/micro-zigfmt/archive/v0.1.1.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      },
+      {
+        "Version": "0.1.0",
+        "Url": "https://github.com/squeek502/micro-zigfmt/archive/v0.1.0.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "fmt",
+    "Description": "A multi-language formatting plugin for Micro",
+    "Tags": [
+      "beautifying",
+      "beautifier",
+      "beautify",
+      "formatter",
+      "formatting",
+      "multi-language",
+      "pretty-printer",
+      "prettifier"
+    ],
+    "Versions": [
+      {
+        "Version": "3.2.0",
+        "Url": "https://github.com/sum01/fmt-micro/archive/v3.2.0.zip",
+        "Require": {
+          "micro": ">=1.3.0"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "jump",
+    "Description": "Jump to any function, class or heading with F4. Go, Markdown, Python, C...",
+    "Website": "https://github.com/terokarvinen/micro-jump",
+    "Tags": [
+      "ctags",
+      "fzf",
+      "symbols",
+      "code browser",
+      "jump"
+    ],
+    "Versions": [
+      {
+        "Version": "0.0.5",
+        "Url": "https://github.com/terokarvinen/micro-jump/archive/v0.0.4.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "monokai-dark",
+    "Description": "A dark monokai colorscheme for micro",
+    "Tags": [
+      "colorscheme"
+    ],
+    "Versions": [
+      {
+        "Version": "0.1.0",
+        "Url": "https://github.com/theodus/micro-monokai-dark/archive/0.1.0.zip",
+        "Require": {
+          "micro": ">=1.1.3"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "wakatime",
+    "Description": "Metrics, insights, and time tracking automatically generated from your programming activity",
+    "Website": "https://github.com/wakatime/micro-wakatime",
+    "Tags": [
+      "productivity",
+      "time tracking",
+      "project",
+      "git",
+      "timer"
+    ],
+    "Versions": [
+      {
+        "Version": "1.0.0",
+        "Url": "https://github.com/wakatime/micro-wakatime/archive/1.0.0.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      },
+      {
+        "Version": "1.0.1",
+        "Url": "https://github.com/wakatime/micro-wakatime/archive/1.0.1.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      },
+      {
+        "Version": "1.0.2",
+        "Url": "https://github.com/wakatime/micro-wakatime/archive/1.0.2.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      },
+      {
+        "Version": "1.0.3",
+        "Url": "https://github.com/wakatime/micro-wakatime/archive/1.0.3.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      }
+    ]
+  },
+  {
+    "Name": "acme",
+    "Description": "Acme style editing plugin",
+    "Tags": [
+      "acme",
+      "plan9"
+    ],
+    "Versions": [
+      {
+        "Version": "0.0.3",
+        "Url": "https://github.com/xxuejie/micro-acme/archive/v0.0.3.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      },
+      {
+        "Version": "0.0.2",
+        "Url": "https://github.com/xxuejie/micro-acme/archive/v0.0.2.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      },
+      {
+        "Version": "0.0.1",
+        "Url": "https://github.com/xxuejie/micro-acme/archive/v0.0.1.zip",
+        "Require": {
+          "micro": ">=2.0.0"
+        }
+      }
+    ]
+  }
+]
diff --git a/pkgs/applications/editors/micro/plugins/update.sh b/pkgs/applications/editors/micro/plugins/update.sh
new file mode 100755
index 000000000000..355ae225e65a
--- /dev/null
+++ b/pkgs/applications/editors/micro/plugins/update.sh
@@ -0,0 +1,79 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnugrep jq nix-prefetch findutils
+
+set -euo pipefail
+#set -x
+
+SCRIPT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" &> /dev/null && pwd)
+
+function official_plugin_channel_repos {
+    # fetch list of repos, filter json5 comments, extract urls
+    curl 'https://raw.githubusercontent.com/micro-editor/plugin-channel/master/channel.json' \
+        | grep -v '^ *// ' \
+        | jq '.[]' --raw-output \
+        | grep -v "a11ce/micro-yapf"
+}
+
+function unofficial_repos {
+    # The official plugin channel is kinda unresponsive
+    # Echo additional urls here to add packages from 3rd party repositories
+
+    # https://github.com/micro-editor/plugin-channel/pull/81
+    echo "https://raw.githubusercontent.com/MuratovAS/micro-yosyslint/main/repo.json"
+
+    # https://github.com/micro-editor/plugin-channel/pull/80
+    echo "https://raw.githubusercontent.com/MuratovAS/micro-fzfinder/main/repo.json"
+
+    # https://github.com/micro-editor/plugin-channel/pull/79
+    echo "https://raw.githubusercontent.com/lukhof/splitterm/main/repo.json"
+
+    # https://github.com/micro-editor/plugin-channel/pull/68
+    echo "https://raw.githubusercontent.com/serge-v/micro-delve/main/repo.json"
+
+    # https://github.com/micro-editor/plugin-channel/pull/70
+    echo "https://raw.githubusercontent.com/kesslern/micro-emacs-select/main/repo.json"
+
+    # https://github.com/micro-editor/plugin-channel/pull/72
+    echo "https://raw.githubusercontent.com/xxuejie/micro-acme/main/repo.json"
+
+    # https://github.com/micro-editor/plugin-channel/pull/75
+    echo "https://raw.githubusercontent.com/sebkolind/micro-linter-typescript/master/repo.json"
+
+    # https://github.com/micro-editor/plugin-channel/pull/77
+    echo "https://raw.githubusercontent.com/sebkolind/micro-prettier/master/repo.json"
+
+    # https://github.com/micro-editor/plugin-channel/pull/78
+    echo "https://raw.githubusercontent.com/sebkolind/micro-ag/master/repo.json"
+
+    # https://github.com/micro-editor/plugin-channel/pull/44
+    echo "https://raw.githubusercontent.com/ibotdeu/exec-plugin/master/repo.json"
+
+    # https://github.com/micro-editor/plugin-channel/pull/42
+    echo "https://raw.githubusercontent.com/pennie-quinn/micro-plugin-autosave/master/repo.json"
+
+    # https://github.com/micro-editor/plugin-channel/pull/33
+    echo "https://raw.githubusercontent.com/dwwmmn/micro-sunny-day/master/repo.json"
+}
+
+# concat repo urls, sort, fetch each, join, write
+cat <(official_plugin_channel_repos) \
+    <(unofficial_repos) \
+    | sort \
+    | xargs -d '\n' -n 1 -P 4 curl \
+    | jq -s add \
+    > "$SCRIPT_DIR"/plugin-repos.json
+
+# for each url, download + compute hash, format, join, write
+<"$SCRIPT_DIR"/plugin-repos.json jq '.[] | .Versions[] | .Url' --raw-output | sort |
+while read url; do
+    #if HASH="$(nix-prefetch-url --quiet --unpack "$url")"; then
+    if HASH="$(nix-prefetch fetchzip --stripRoot --expr false --url "$url")"; then
+        echo "$url" | jq --raw-input "{(.): \"$HASH\"}"
+    else
+        echo "$url" | jq --raw-input "{(.): null}"
+    fi
+done \
+    | jq -s add \
+    > "$SCRIPT_DIR"/plugin-hashes.json
+
+echo "Done!"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c30e5a9a8db6..7b88d7ab2f8d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30148,6 +30148,8 @@ with pkgs;
 
   micro = callPackage ../applications/editors/micro { };
 
+  microPlugins = callPackage  ../applications/editors/micro/plugins { };
+
   mle = callPackage ../applications/editors/mle { };
 
   nano = callPackage ../applications/editors/nano { };

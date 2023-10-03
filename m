From: "Matthieu Coudron" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] openrussian-cli: mark as broken
Date: Tue, 03 Oct 2023 15:51:45 +0000
Message-ID: <258819.patch.7acb6b6b76d0@nixpkgs.nixlore.dev>
In-Reply-To: <258819@nixpkgs.nixlore.dev>
References: <258819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258819/commits/7acb6b6b76d06960f0e119f7c29cdcb9c86ab229
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openrussian-cli breaks on master previous to this PR with:

> patching sources
> updateAutotoolsGnuConfigScriptsPhase
> building
> build flags: SHELL=/nix/store/xdqlrixlspkks50m9b0mpvag65m3pf2w-bash-5.2-p15/bin/bash LUA=/nix/store/qx7i2wd5clvzislr1ix5j6173kryj1ln-lua-5.3.6-env/bin/lua LUAC=/nix/store/qx7i2wd5clvzislr1ix5j6173kryj1ln-lua-5.3.6-env/bin/luac
> echo "#!/nix/store/qx7i2wd5clvzislr1ix5j6173kryj1ln-lua-5.3.6-env/bin/lua" >openrussian
> /nix/store/qx7i2wd5clvzislr1ix5j6173kryj1ln-lua-5.3.6-env/bin/luac -o - openrussian.lua >>openrussian
> chmod a+x openrussian
> rm -f openrussian-sqlite3.db
> unzip -p openrussian-sql.zip openrussian.sql | awk -f ./mysql2sqlite - | sqlite3 openrussian-sqlite3.db
> awk: ./mysql2sqlite:214: warning: regexp escape sequence `\"' is not a known regexp operator
> memory
> sqlite3 openrussian-sqlite3.db -batch <postprocess.sql
> Parse error near line 21: no such column: '
>   TO bare_inflections SELECT word_id, REPLACE(temp, "'", "") AS bare FROM (  --
>                                       error here ---^
---
 pkgs/misc/openrussian-cli/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/openrussian-cli/default.nix b/pkgs/misc/openrussian-cli/default.nix
index 038bdd5a73f1..6c62315143b7 100644
--- a/pkgs/misc/openrussian-cli/default.nix
+++ b/pkgs/misc/openrussian-cli/default.nix
@@ -55,5 +55,6 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ zane ];
     mainProgram = "openrussian";
     platforms   = platforms.unix;
+    broken = true;
   };
 }

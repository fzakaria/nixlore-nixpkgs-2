From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] buildRebar3: fix compilation
Date: Mon, 10 May 2021 03:50:53 +0000
Message-ID: <122415.patch.2a08f41802bd@nixpkgs.nixlore.dev>
In-Reply-To: <122415@nixpkgs.nixlore.dev>
References: <122415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122415/commits/2a08f41802bd1fd87e20baf6879ec9a1b95ab2d0
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/rebar3/rebar3-nix-bootstrap            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/rebar3/rebar3-nix-bootstrap b/pkgs/development/tools/build-managers/rebar3/rebar3-nix-bootstrap
index f1deed1df352..22a1abb81579 100755
--- a/pkgs/development/tools/build-managers/rebar3/rebar3-nix-bootstrap
+++ b/pkgs/development/tools/build-managers/rebar3/rebar3-nix-bootstrap
@@ -87,7 +87,7 @@ bootstrap_plugins(#data{plugins = Plugins}) ->
 -spec bootstrap_libs(#data{}) -> ok.
 bootstrap_libs(#data{erl_libs = ErlLibs}) ->
     io:format("Bootstrapping dependent libraries~n"),
-    Target = "_build/default/lib/",
+    Target = "_checkout/default/lib/",
     Paths = string:tokens(ErlLibs, ":"),
     CopiableFiles =
         lists:foldl(fun(Path, Acc) ->

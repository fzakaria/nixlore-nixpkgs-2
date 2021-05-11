From: "Adrian Gierakowski" <agierakowski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] flatten_references_graph: fix typo egdes => edges
Date: Tue, 11 May 2021 17:15:09 +0000
Message-ID: <122608.patch.88bdfb156538@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608/commits/88bdfb156538de8f45e04bafc8152b6faf0ce54b
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/flatten_references_graph/lib.py                       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/lib.py b/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/lib.py
index bca665379ce0..e3277177f401 100644
--- a/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/lib.py
+++ b/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/lib.py
@@ -114,7 +114,7 @@ def subcomponent_multi(graph, vertices, mode="out"):
 
 
 @curry
-def egdes_for_reference_graph_node(path_to_size_dict, reference_graph_node):
+def edges_for_reference_graph_node(path_to_size_dict, reference_graph_node):
     source = reference_graph_node["path"]
     return map(
         lambda x: {"source": source, "target": x},
@@ -170,7 +170,7 @@ def references_graph_to_igraph(references_graph):
     return igraph.Graph.DictList(
         map(vertex_from_reference_graph_node, references_graph),
         unnest_iterable(map(
-            egdes_for_reference_graph_node(path_to_size_dict),
+            edges_for_reference_graph_node(path_to_size_dict),
             references_graph
         )),
         directed=True

From: "Adrian Gierakowski" <agierakowski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] build-support/docker: customisable layering strategy
Date: Tue, 11 May 2021 17:15:06 +0000
Message-ID: <122608.patch.5b4a8db4d9ae@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608/commits/5b4a8db4d9ae791a4d2a1f205806ef95c3efc853
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow customisation of the algorithm used to convert nix references
graph (created from docker image contents) to docker layers.

A collection of building blocks (python functions) is provided, which
use can assembled into a processing pipeline by specifying a list of
operations (and their initial arguments) via a nix list.

Nix references graph if first converted into a python igraph.Graph
object (with each vertex representing a nix path), which is then fed
into the user defined pipeline. Each stage in the pipeline represents a
function call, with initial arguments specified by the user in nix, and
the last argument being the result of the previous stage in the pipeline
(or the initial Graph object). Each step of the pipeline is expected to
produce a data structure consisting of arbitrarily  nested lists/dicts
with Graph objects (representing docker layers) at it's leafs. The
result of the last stage in the pipeline is recursively flattened (with
each dict converted into list of values), until a flat list of Graphs
remains. This is then output as a json array of arrays (each Graph
converted into an array of paths).

This functionality is made available via new `layeringPipeline` argument
to the `streamLayeredImage`/`buildLayeredImage` functions. The default
value of the argument has been chosen to to preserve current layering
behaviour.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/build-support/docker/default.nix         |   93 +-
 pkgs/build-support/docker/make-layers.nix     |   47 +
 .../popularity-contest-layering-pipeline.nix  |   34 +
 .../fl/flattenReferencesGraph/dev-shell.nix   |   54 +
 .../fl/flattenReferencesGraph/helpers.nix     |   36 +
 .../fl/flattenReferencesGraph/package.nix     |   32 +
 .../fl/flattenReferencesGraph/src/.flake8     |    4 +
 .../fl/flattenReferencesGraph/src/.gitignore  |    1 +
 .../src/flatten_references_graph/__init__.py  |    0
 .../src/flatten_references_graph/__main__.py  |   48 +
 .../flatten_references_graph/__main___test.py |   52 +
 .../fake-references-graph.json                |   31 +
 ...-references-graph-main-input-no-paths.json |   23 +
 .../flatten-references-graph-main-input.json  |   36 +
 .../real-references-graph.json                | 4402 +++++++++++++++++
 .../flatten_references_graph.py               |   45 +
 .../flatten_references_graph_test.py          |  121 +
 .../src/flatten_references_graph/lib.py       |  329 ++
 .../src/flatten_references_graph/lib_test.py  |  199 +
 .../src/flatten_references_graph/pipe.py      |   80 +
 .../src/flatten_references_graph/pipe_test.py |  153 +
 .../popularity_contest.py                     |  398 ++
 .../popularity_contest_test.py                |  335 ++
 .../flatten_references_graph/split_paths.py   |  227 +
 .../split_paths_test.py                       |  184 +
 .../flatten_references_graph/subcomponent.py  |   67 +
 .../subcomponent_test.py                      |  219 +
 .../flatten_references_graph/test_helpers.py  |   37 +
 .../fl/flattenReferencesGraph/src/setup.py    |   17 +
 pkgs/top-level/all-packages.nix               |    2 +
 30 files changed, 7243 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/build-support/docker/make-layers.nix
 create mode 100644 pkgs/build-support/docker/popularity-contest-layering-pipeline.nix
 create mode 100644 pkgs/by-name/fl/flattenReferencesGraph/dev-shell.nix
 create mode 100644 pkgs/by-name/fl/flattenReferencesGraph/helpers.nix
 create mode 100644 pkgs/by-name/fl/flattenReferencesGraph/package.nix
 create mode 100644 pkgs/by-name/fl/flattenReferencesGraph/src/.flake8
 create mode 100644 pkgs/by-name/fl/flattenReferencesGraph/src/.gitignore
 create mode 100644 pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/__init__.py
 create mode 100644 pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/__main__.py
 create mode 100644 pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/__main___test.py
 create mode 100644 pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/__test_fixtures/fake-references-graph.json
 create mode 100644 pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/__test_fixtures/flatten-references-graph-main-input-no-paths.json
 create mode 100644 pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/__test_fixtures/flatten-references-graph-main-input.json
 create mode 100644 pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/__test_fixtures/real-references-graph.json
 create mode 100644 pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/flatten_references_graph.py
 create mode 100644 pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/flatten_references_graph_test.py
 create mode 100644 pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/lib.py
 create mode 100644 pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/lib_test.py
 create mode 100644 pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/pipe.py
 create mode 100644 pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/pipe_test.py
 create mode 100644 pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/popularity_contest.py
 create mode 100644 pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/popularity_contest_test.py
 create mode 100644 pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/split_paths.py
 create mode 100644 pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/split_paths_test.py
 create mode 100644 pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/subcomponent.py
 create mode 100644 pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/subcomponent_test.py
 create mode 100644 pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/test_helpers.py
 create mode 100644 pkgs/by-name/fl/flattenReferencesGraph/src/setup.py

[nixlore: this patch is 301687 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
diff --git a/pkgs/build-support/docker/make-layers.nix b/pkgs/build-support/docker/make-layers.nix
diff --git a/pkgs/build-support/docker/popularity-contest-layering-pipeline.nix b/pkgs/build-support/docker/popularity-contest-layering-pipeline.nix
diff --git a/pkgs/by-name/fl/flattenReferencesGraph/dev-shell.nix b/pkgs/by-name/fl/flattenReferencesGraph/dev-shell.nix
diff --git a/pkgs/by-name/fl/flattenReferencesGraph/helpers.nix b/pkgs/by-name/fl/flattenReferencesGraph/helpers.nix
diff --git a/pkgs/by-name/fl/flattenReferencesGraph/package.nix b/pkgs/by-name/fl/flattenReferencesGraph/package.nix
diff --git a/pkgs/by-name/fl/flattenReferencesGraph/src/.flake8 b/pkgs/by-name/fl/flattenReferencesGraph/src/.flake8
diff --git a/pkgs/by-name/fl/flattenReferencesGraph/src/.gitignore b/pkgs/by-name/fl/flattenReferencesGraph/src/.gitignore
diff --git a/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/__init__.py b/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/__init__.py
diff --git a/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/__main__.py b/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/__main__.py
diff --git a/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/__main___test.py b/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/__main___test.py
diff --git a/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/__test_fixtures/fake-references-graph.json b/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/__test_fixtures/fake-references-graph.json
diff --git a/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/__test_fixtures/flatten-references-graph-main-input-no-paths.json b/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/__test_fixtures/flatten-references-graph-main-input-no-paths.json
diff --git a/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/__test_fixtures/flatten-references-graph-main-input.json b/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/__test_fixtures/flatten-references-graph-main-input.json
diff --git a/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/__test_fixtures/real-references-graph.json b/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/__test_fixtures/real-references-graph.json
diff --git a/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/flatten_references_graph.py b/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/flatten_references_graph.py
diff --git a/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/flatten_references_graph_test.py b/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/flatten_references_graph_test.py
diff --git a/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/lib.py b/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/lib.py
diff --git a/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/lib_test.py b/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/lib_test.py
diff --git a/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/pipe.py b/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/pipe.py
diff --git a/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/pipe_test.py b/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/pipe_test.py
diff --git a/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/popularity_contest.py b/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/popularity_contest.py
diff --git a/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/popularity_contest_test.py b/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/popularity_contest_test.py
diff --git a/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/split_paths.py b/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/split_paths.py
diff --git a/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/split_paths_test.py b/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/split_paths_test.py
diff --git a/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/subcomponent.py b/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/subcomponent.py
diff --git a/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/subcomponent_test.py b/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/subcomponent_test.py
diff --git a/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/test_helpers.py b/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/test_helpers.py
diff --git a/pkgs/by-name/fl/flattenReferencesGraph/src/setup.py b/pkgs/by-name/fl/flattenReferencesGraph/src/setup.py
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/5b4a8db4d9ae791a4d2a1f205806ef95c3efc853.patch

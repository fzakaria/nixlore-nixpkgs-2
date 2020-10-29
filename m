From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.diagrams: init at 0.17.0
Date: Thu, 29 Oct 2020 17:46:23 +0000
Message-ID: <101533.c718916549@nixpkgs.nixlore.dev>
In-Reply-To: <101533@nixpkgs.nixlore.dev>
References: <101533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101533#issuecomment-718916549
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds after patching the upstream git checkout like this and adding `format = "pyproject";`:

```diff
diff --git a/pyproject.toml b/pyproject.toml
index 8725f84..c134ab8 100644
--- a/pyproject.toml
+++ b/pyproject.toml
@@ -11,8 +11,8 @@ include = ["resources/**/*"]
 
 [tool.poetry.dependencies]
 python = "^3.6"
-graphviz = "^0.13.2"
-jinja2 = "^2.10"
+graphviz = "^0.14.1"
+jinja2 = "^2.11"
 contextvars = { version = "^2.4", python = "~3.6" }
 
 [tool.poetry.dev-dependencies]
@@ -24,3 +24,7 @@ isort = "^4.3"
 
 [tool.black]
 line-length = 120
+
+[build-system]
+requires = ["poetry_core>=1.0.0"]
+build-backend = "poetry.core.masonry.api"
```


You're also missing `jinja2` and both graphviz and jinja2 should be `propagatedBuildInputs` if you're planning to use this as a library. See https://github.com/mingrammer/diagrams/blob/v0.17.0/pyproject.toml#L12-L16

You'll also need `poetry` in your `nativeBuildInputs`.

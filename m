From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: datadog-agent does not include integration/plugins
Date: Tue, 28 Mar 2023 16:43:31 +0000
Message-ID: <222932.c1487266499@nixpkgs.nixlore.dev>
In-Reply-To: <222932@nixpkgs.nixlore.dev>
References: <222932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222932#issuecomment-1487266499
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most likely we need to use pyproject to build it properly:

```
diff --git a/pkgs/tools/networking/dd-agent/integrations-core.nix b/pkgs/tools/networking/dd-agent/integrations-core.nix
index a8b6fc71370..75261505140 100644
--- a/pkgs/tools/networking/dd-agent/integrations-core.nix
+++ b/pkgs/tools/networking/dd-agent/integrations-core.nix
@@ -59,6 +59,7 @@ let
   datadog_checks_base = buildIntegration {
     pname = "checks-base";
     sourceRoot = "datadog_checks_base";
+    format = "pyproject";
     nativeBuildInputs = with python.pkgs; [ hatchling ];
     propagatedBuildInputs = with python.pkgs; [
       cachetools
```

That results into missing ddtrace package, which needs to be added.

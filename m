From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.strawberry-graphql: init at 0.125.0
Date: Sat, 20 Aug 2022 08:23:48 +0000
Message-ID: <185838.c1221257452@nixpkgs.nixlore.dev>
In-Reply-To: <185838@nixpkgs.nixlore.dev>
References: <185838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185838#issuecomment-1221257452
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 auto backport in `release-22.05` not working:
```diff
diff --cc pkgs/top-level/python-packages.nix
index 20cb443bfcc,5690e412683..00000000000
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@@ -9996,6 -10399,10 +9996,13 @@@ in

    stravalib = callPackage ../development/python-modules/stravalib { };

++<<<<<<< HEAD
++=======
+   strawberry-graphql = callPackage ../development/python-modules/strawberry-graphql { };
+
+   streamdeck = callPackage ../development/python-modules/streamdeck { };
+
++>>>>>>> dd9fe977708 (python3Packages.strawberry-graphql: init at 0.125.0)
    streaming-form-data = callPackage ../development/python-modules/streaming-form-data { };

    streamlabswater = callPackage ../development/python-modules/streamlabswater { };

```
Package builds and works fine:
```
Usage: strawberry [OPTIONS] COMMAND [ARGS]...

Options:
  --help  Show this message and exit.

Commands:
  codegen        Generate code from a query
  export-schema  Exports the schema
  server         Starts debug server

```

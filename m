From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.pyqldb: init at 3.2.2
Date: Wed, 30 Mar 2022 21:36:05 +0000
Message-ID: <165871.rc838986128@nixpkgs.nixlore.dev>
In-Reply-To: <165871.rc838686109@nixpkgs.nixlore.dev>
References: <165871@nixpkgs.nixlore.dev> <165871.rc838686109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165871#discussion_r838986128
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ionhash/default.nix b/pkgs/development/python-modules/ionhash/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace setup.py --replace "'pytest-runner'," ""
> +  '';
> +
> +  propagatedBuildInputs = [ amazon-ion six ];
> +
> +  checkInputs = [ pytestCheckHook ];

I got it working with the following patch:
```
diff --git a/tests/__init__.py b/tests/__init__.py
index ec19af4..9fc3b33 100644
--- a/tests/__init__.py
+++ b/tests/__init__.py
@@ -15,7 +15,8 @@ import amazon.ion
 from amazon.ion.core import MultimapValue
 from amazon.ion.simple_types import _ion_type_for
 
-from collections import MutableMapping, OrderedDict
+from collections import OrderedDict
+from collections.abc import MutableMapping
 import six
```

Should I add the custom patch to the repo or perhaps do a PR and use fetchpatch to apply it?

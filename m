From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmymoney: 5.1.1 -> 5.1.2
Date: Wed, 29 Dec 2021 23:43:24 +0000
Message-ID: <152521.rc776526336@nixpkgs.nixlore.dev>
In-Reply-To: <152521.patch.f78a223b27dc@nixpkgs.nixlore.dev>
References: <152521@nixpkgs.nixlore.dev> <152521.patch.f78a223b27dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152521#discussion_r776526336
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/kmymoney/pythonpath.patch b/pkgs/applications/office/kmymoney/pythonpath.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/kmymoney/plugins/weboob/interface/weboobinterface.cpp
> ++++ b/kmymoney/plugins/weboob/interface/weboobinterface.cpp
> +@@ -65,6 +65,8 @@ WeboobInterface::WeboobInterface() :
> + 
> +         PyObject *sys = PyImport_ImportModule("sys");
> +         PyObject *path = PyObject_GetAttrString(sys, "path");
> ++        PyObject *pythonpath = PyUnicode_FromString("@pythonpath@");
> ++        PyList_Append(path, pythonpath);

I really wonder why this doesn't work either.

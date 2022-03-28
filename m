From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry: apply toPythonApplication
Date: Mon, 28 Mar 2022 06:41:53 +0000
Message-ID: <165906.c1080259812@nixpkgs.nixlore.dev>
In-Reply-To: <165906@nixpkgs.nixlore.dev>
References: <165906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165906#issuecomment-1080259812
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Practically they are same.

> The buildPythonApplication function is practically the same as buildPythonPackage. The main purpose of this function is to build a Python package where one is interested only in the executables, and not importable modules. For that reason, when adding this package to a python.buildEnv, the modules won’t be made available. Another difference is that buildPythonPackage by default prefixes the names of the packages with the version of the interpreter. Because this is irrelevant for applications, the prefix is omitted.

Internally, `mkPoetryApplication` use `buildPythonPackage` which makes `poetry` a library. So I add the `toPythonApplication` function to convert the library to an application in the top-level package collection.

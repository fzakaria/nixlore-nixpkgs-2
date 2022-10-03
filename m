From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages: ensure all derivations provide python modules
Date: Mon, 03 Oct 2022 11:32:40 +0000
Message-ID: <194205.c1265307737@nixpkgs.nixlore.dev>
In-Reply-To: <194205@nixpkgs.nixlore.dev>
References: <194205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194205#issuecomment-1265307737
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ha, no, this test fails because I forgot about setuphooks. In this case the `wrapPython` hook:
```
error: wrapPython should use `buildPythonPackage` or `toPythonModule` if it is to be part of the Python packages set.
```
I wonder how to exempt those...

We really need types in Nixpkgs so we can check them and filter based on them.

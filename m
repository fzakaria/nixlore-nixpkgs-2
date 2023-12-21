From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: don't use python3Minimal where it is not required
Date: Thu, 21 Dec 2023 01:17:28 +0000
Message-ID: <254773.c1865343018@nixpkgs.nixlore.dev>
In-Reply-To: <254773@nixpkgs.nixlore.dev>
References: <254773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254773#issuecomment-1865343018
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How is python3Minimal a cache miss when the usage you remove are in places that are built by hydra?

Normally no pythonPackages are built with the minimal (or full) interpreter variant, so they must be extra built including the python bootstrap chain up to pip.

Generally python3Minimal (and python3Full) is only meant to be used for boostrapping (see the required overwrites when constructing a python env) or when there are other good reasons (eg in the kernel build) but not in random places in repo.

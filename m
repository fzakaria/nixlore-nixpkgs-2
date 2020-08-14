From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk_9: init at 9.0.1
Date: Fri, 14 Aug 2020 20:29:35 +0000
Message-ID: <95450.c674259880@nixpkgs.nixlore.dev>
In-Reply-To: <95450@nixpkgs.nixlore.dev>
References: <95450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95450#issuecomment-674259880
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you think about keeping the python3Packages.vtk using VTK7? Or you think it's better to add a python3Packages.vtk_7?

We try to only have 1 version of a package for a given interpreter. This avoid situations where a number of packages bring in many version of a given package. But at runtime, python will import only one. So some packages will be implicitly broken by the introduction of many versions.

I would select which ever one is most commonly used. Then bump when relevant


> Other problem is that some packages depending on VTK only work with the version 8, not with the version 9. I need to update those packages. See:

I probably would not bump the `vtk` attribute, but rather just introduce a `vtk_9` which people can use.

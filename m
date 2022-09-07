From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: unvendor some of the dependencies, fix on darwin
Date: Wed, 07 Sep 2022 03:00:11 +0000
Message-ID: <187016.c1238851994@nixpkgs.nixlore.dev>
In-Reply-To: <187016@nixpkgs.nixlore.dev>
References: <187016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187016#issuecomment-1238851994
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `f3d` build fails during configuring due to missing libraries but perhaps as with #178367 propagating some of these additional libraries from `vtk_9` is the correct solution.

Thank you for this summary. I agree, propagating the libraries is a solution. Although, it's a bit unusual that they are needed ~in runtime~**during CMake target import**. One would think that VTK developers how to best use CMake, but it could be still a bug caused by lack of testing in environments with separated dependencies.

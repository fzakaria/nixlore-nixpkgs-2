From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dust3D
Date: Wed, 17 Jun 2020 18:10:25 +0000
Message-ID: <90231.c645535963@nixpkgs.nixlore.dev>
In-Reply-To: <90231@nixpkgs.nixlore.dev>
References: <90231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90231#issuecomment-645535963
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a quick look at packaging this. Frankly, it's a massive pain, as many of the dependencies are "vendored", for example, instant-meshes doesn't build a static or shared library which can be linked against by dust3d, so dust3d needs the entire instant-meshes source tree in a subdirectory. instant-meshes itself has at least six vendored dependencies of its own, with no option to use system libraries instead, even if they exist.

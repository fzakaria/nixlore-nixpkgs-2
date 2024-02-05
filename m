From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: support Go workspaces (or introduce buildGoWorkspace?)
Date: Mon, 05 Feb 2024 11:10:02 +0000
Message-ID: <203039.c1926737668@nixpkgs.nixlore.dev>
In-Reply-To: <203039@nixpkgs.nixlore.dev>
References: <203039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203039#issuecomment-1926737668
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure we should add a builder for Go workspaces, but in case we decide to do so, there is an interesting change in Go 1.22 that allows to vendor dependencies of a Go workspace:

> Commands in [workspaces](https://go.dev/ref/mod#workspaces) can now use a vendor directory containing the dependencies of the workspace. The directory is created by [go work vendor](https://tip.golang.org/pkg/cmd/go#hdr-Make_vendored_copy_of_dependencies), and used by build commands when the -mod flag is set to vendor, which is the default when a workspace vendor directory is present.
> 
> Note that the vendor directory's contents for a workspace are different from those of a single module: if the directory at the root of a workspace also contains one of the modules in the workspace, its vendor directory can contain the dependencies of either the workspace or of the module, but not both.

https://tip.golang.org/doc/go1.22#go-command

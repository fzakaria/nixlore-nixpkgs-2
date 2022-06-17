From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] RStudio: 1.4.1717 -> 2022.02.3+492
Date: Fri, 17 Jun 2022 09:25:42 +0000
Message-ID: <177021.rc899942400@nixpkgs.nixlore.dev>
In-Reply-To: <177021.rc895214615@nixpkgs.nixlore.dev>
References: <177021@nixpkgs.nixlore.dev> <177021.rc895214615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177021#discussion_r899942400
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/use-system-node.patch b/pkgs/applications/editors/rstudio/use-system-node.patch
> @@ -0,0 +1,28 @@
> [...]
> +-   </condition>
> +-
> +-
> +-   <available
> +-      property="node.bin"
> +-      value="/opt/rstudio-tools/dependencies/common/node/${node.version}/bin/node"
> +-      file="/opt/rstudio-tools/dependencies/common/node/${node.version}/bin/node"/>
> ++   <property name="node.bin" value="/usr/bin/node"/>

> What behaviour do you not want to change?

i do not want to start using Nix variables inside a patch, that are written for an FHS to determine the Nix FHS. I do not see the advantage over the current approach.

> I don't see a problem using `substitutInPlace` as it is done with `pandoc`

As you mentioned it is done there, so why I should start using nix variables inside a patch? I think we talking past each other here.

> Maybe I got you wrong, but even if it is only mandatory during build time, `nativeBuildInputs` are not available in `/usr/bin` even during the build phase.

The manual say explicit that they are available during build time: [6.3.1.2. nativeBuildInputs](https://nixos.org/manual/nixpkgs/stable/#chap-quick-start)

> A list of dependencies whose host platform is the new derivation’s build platform, and target platform is the new derivation’s host platform. These are programs and libraries used at build-time that, if they are a compiler or similar tool, produce code to run at run-time—i.e. tools used to build the new derivation. If the dependency doesn’t care about the target platform (i.e. isn’t a compiler or similar tool), put it here, rather than in depsBuildBuild or depsBuildTarget. This could be called depsBuildHost but nativeBuildInputs is used for historical continuity.

> Since these packages are able to be run at build-time, they are added to the PATH, as described above. But since these packages are only guaranteed to be able to run then, they shouldn’t persist as run-time dependencies. This isn’t currently enforced, but could be in the future.

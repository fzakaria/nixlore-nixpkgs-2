From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] RStudio: 1.4.1717 -> 2022.02.3+492
Date: Fri, 17 Jun 2022 09:10:47 +0000
Message-ID: <177021.rc899930046@nixpkgs.nixlore.dev>
In-Reply-To: <177021.rc895214615@nixpkgs.nixlore.dev>
References: <177021@nixpkgs.nixlore.dev> <177021.rc895214615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177021#discussion_r899930046
X-GitHub-Login: neosimsim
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

> I would not change the behaviour, because it is very "understandable", a

@MrTarantoga What behaviour do you not want to change? 

> Maybe I'm wrong, in that case we can still do substituteInPlace afterwards I think.

I don't see a problem using `substitutInPlace` as it is done with `pandoc` https://github.com/NixOS/nixpkgs/pull/177021/files#diff-7a68076d70e2a1aaeee753bf78956eb8e77a550121f5fca11bc700a28f88644eR146

> my understanding node is only mandatory during build time,

@MrTarantoga Maybe I got you wrong, but even if it is only mandatory during build time, `nativeBuildInputs` are not available in `/usr/bin` even during the build phase.

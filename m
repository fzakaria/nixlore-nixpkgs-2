From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] RStudio: 1.4.1717 -> 2022.02.3+492
Date: Sun, 12 Jun 2022 18:05:59 +0000
Message-ID: <177021.rc895214615@nixpkgs.nixlore.dev>
In-Reply-To: <177021.patch.f4c5c86fbbe2@nixpkgs.nixlore.dev>
References: <177021@nixpkgs.nixlore.dev> <177021.patch.f4c5c86fbbe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177021#discussion_r895214615
X-GitHub-Login: necrophcodr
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

I'm not sure if this is appropriate. Can we guarantee that `/usr/bin/node` exists after installing this?

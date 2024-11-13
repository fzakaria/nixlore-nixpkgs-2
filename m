From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: metabase: Cannot run program "java": error=2, No such file or directory
Date: Wed, 13 Nov 2024 18:55:18 +0000
Message-ID: <227651.c2474475187@nixpkgs.nixlore.dev>
In-Reply-To: <227651@nixpkgs.nixlore.dev>
References: <227651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227651#issuecomment-2474475187
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is peculiar. The wrapper executes the JAR using jdk11:
https://github.com/NixOS/nixpkgs/blob/efdd0dd6f08801860ecad75a3a81d2dba7e51191/pkgs/servers/metabase/default.nix#L18

And the module simply executes that wrapper:
https://github.com/NixOS/nixpkgs/blob/efdd0dd6f08801860ecad75a3a81d2dba7e51191/nixos/modules/services/misc/metabase.nix#L95

I wonder if we should be adding jdk11 to PATH in the wrapper, then having it use `java` without using its store path.

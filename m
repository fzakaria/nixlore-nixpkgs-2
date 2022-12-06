From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbus: init at 23.2.0
Date: Tue, 06 Dec 2022 09:00:16 +0000
Message-ID: <193216.rc1040677389@nixpkgs.nixlore.dev>
In-Reply-To: <193216.rc1040085270@nixpkgs.nixlore.dev>
References: <193216@nixpkgs.nixlore.dev> <193216.rc1040085270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193216#discussion_r1040677389
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/nimbus/default.nix b/pkgs/applications/blockchains/nimbus/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    # Fix for Nim compiler calling 'git rev-parse' and 'lsb_release'.
> +    fakeGit = writeScriptBin "git" "echo $commit";
> +    fakeLsbRelease = writeScriptBin "lsb_release" "echo nix";
> +  in [ fakeGit fakeLsbRelease which nim ];
> +
> +  enableParallelBuilding = true;
> +
> +  NIMFLAGS = lib.optionalString (!nativeBuild) " -d:disableMarchNative";

Ok.

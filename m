From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roomeqwizard: init at 5.20.4
Date: Thu, 11 Nov 2021 12:10:04 +0000
Message-ID: <145322.rc747446830@nixpkgs.nixlore.dev>
In-Reply-To: <145322.rc746427628@nixpkgs.nixlore.dev>
References: <145322@nixpkgs.nixlore.dev> <145322.rc746427628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145322#discussion_r747446830
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/roomeqwizard/default.nix b/pkgs/applications/audio/roomeqwizard/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +      sys.adminRights$Boolean=false
> +      sys.installationDir=INSTALLDIR
> +      sys.languageId=en
> +      sys.programGroupDisabled$Boolean=true
> +        '';
> +  };
> +
> +  updateScript = writers.writeBash "${pname}-update.sh" ''

Instead of injecting PATH please do it like https://github.com/NixOS/nixpkgs/blob/2e435a34d5bf50cda3883bdb07d6dd03f899b54c/pkgs/applications/misc/obsidian/default.nix#L22-L29

From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powertop-unstable: init at 2023-04-03
Date: Thu, 06 Apr 2023 03:52:10 +0000
Message-ID: <223822.rc1159255724@nixpkgs.nixlore.dev>
In-Reply-To: <223822.rc1159254775@nixpkgs.nixlore.dev>
References: <223822@nixpkgs.nixlore.dev> <223822.rc1159254775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223822#discussion_r1159255724
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/powertop-unstable/default.nix b/pkgs/os-specific/linux/powertop-unstable/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion {
> +      package = powertop;
> +      command = "powertop --version";
> +      inherit version;
> +    };
> +  };
> +

I don't see huge value in it but it's present in the main `powertop` build file so didn't want to diverge too much from that. It does allow a simple check to confirm the binary has been built correctly so _maybe_ ?

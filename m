From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npush: init at 0.7
Date: Tue, 18 Jan 2022 18:01:25 +0000
Message-ID: <155501.rc787019760@nixpkgs.nixlore.dev>
In-Reply-To: <155501.patch.78c338cb1006@nixpkgs.nixlore.dev>
References: <155501@nixpkgs.nixlore.dev> <155501.patch.78c338cb1006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155501#discussion_r787019760
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/npush/run.nix b/pkgs/games/npush/run.nix
> @@ -0,0 +1,39 @@
> [...]
> +         cp ${npush}/share/npush/levels/* levels/
> +         chmod 644 levels/*
> +      fi
> +
> +      exec "${npush}/bin/npush"
> +    '';
> +    executable = true;
> +    destination = "/bin/run-npush";

These shouldn't be needed if you use the more idiomatic `writeShellScriptBin`

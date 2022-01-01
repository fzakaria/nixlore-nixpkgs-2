From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Sat, 01 Jan 2022 14:48:53 +0000
Message-ID: <153072.rc777114364@nixpkgs.nixlore.dev>
In-Reply-To: <153072.patch.63686e66b744@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev> <153072.patch.63686e66b744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#discussion_r777114364
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/nomachine.nix b/nixos/modules/services/admin/nomachine.nix
> @@ -0,0 +1,247 @@
> [...]
> +
> +        StateDirectory = "nxserver";
> +
> +        RuntimeDirectory = "nxserver";
> +        RuntimeDirectoryPreserve="yes";
> +
> +        # Pre start script needs to run as root
> +        PermissionsStartOnly=true;

This directive has been deprecated. Please create a shell script and use `ExecStartPre = "+${preStartScript}";`

Run a `grep` for `ExecStartPre = "+` and you should find some examples.

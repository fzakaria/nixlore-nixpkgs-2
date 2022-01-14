From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Fri, 14 Jan 2022 15:28:24 +0000
Message-ID: <153072.rc784934878@nixpkgs.nixlore.dev>
In-Reply-To: <153072.patch.63686e66b744@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev> <153072.patch.63686e66b744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#discussion_r784934878
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/nomachine/default.nix b/pkgs/tools/admin/nomachine/default.nix
> @@ -0,0 +1,197 @@
> [...]
> +
> +      a=$(tohexstr "/usr/bin/")
> +      b=$(tohexstr "/run/current-system/sw/bin/")
> +
> +      sed "23,24s/$a/$b/" -i $out/NX/lib/perl/nxnode/Common/NXShellCommands.pm
> +      sed "23,24s/$a/$b/" -i $out/NX/lib/perl/nxserver/Common/NXShellCommands.pm
> +      sed "92,93s/$a/$b/" -i $out/NX/lib/perl/nxnode/NXCommands.pm
> +      sed "83,84s/$a/$b/" -i $out/NX/lib/perl/nxserver/NXTools.pm

What this whole thing does is pretty non-obvious and needs to be documented. I'm guessing it's replacing `/usr/bin/` with `/run/current-system/sw/bin` in the `.pm` files, but some information on the escaping and when/if this has to be updated (I'm guessing it does since it references specific line numbers?) would be good.

From: "gpl" <gpl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvisor: 20210518.0 -> 20220905.0
Date: Sun, 04 Sep 2022 19:03:54 +0000
Message-ID: <189698.rc962356043@nixpkgs.nixlore.dev>
In-Reply-To: <189698.rc962355101@nixpkgs.nixlore.dev>
References: <189698@nixpkgs.nixlore.dev> <189698.rc962355101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189698#discussion_r962356043
X-GitHub-Login: gpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/gvisor/default.nix b/pkgs/applications/virtualization/gvisor/default.nix
> @@ -1,127 +1,45 @@
> [...]
> -      # Needed for the 'runsc do' subcomand
> -      wrapProgram $out/bin/runsc \
> -        --prefix PATH : ${lib.makeBinPath [ iproute2 iptables procps ]}
> -    '';
> -  };
> +  postInstall = ''
> +    # Needed for the 'runsc do' subcomand
> +    ls -lsah $out/bin/runsc

whoops, forgot to `git add` again

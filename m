From: "deinferno" <deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vmware-host: init at 16.2.3
Date: Mon, 02 May 2022 02:24:22 +0000
Message-ID: <169966.rc862561399@nixpkgs.nixlore.dev>
In-Reply-To: <169966.rc862377935@nixpkgs.nixlore.dev>
References: <169966@nixpkgs.nixlore.dev> <169966.rc862377935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169966#discussion_r862561399
X-GitHub-Login: deinferno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/vmware-workstation/default.nix b/pkgs/applications/virtualization/vmware-workstation/default.nix
> @@ -0,0 +1,419 @@
> [...]
> +    done
> +
> +
> +    # SUID hack
> +
> +    wrapProgram $out/lib/vmware/bin/vmware-vmx
> +    rm $out/lib/vmware/bin/vmware-vmx
> +    ln -s /run/vmware/bin/vmware-vmx $out/lib/vmware/bin/vmware-vmx

vmware-vmx now points to `/run/wrappers/bin`, removed it from module code too. Only `pkexec`, `mount`, `unmount` remain in `/run/vmware/bin` now.

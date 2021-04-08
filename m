From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-copy-id: init at 8.4p1
Date: Thu, 08 Apr 2021 11:14:50 +0000
Message-ID: <105896.rc609584166@nixpkgs.nixlore.dev>
In-Reply-To: <105896.patch.858461a04545@nixpkgs.nixlore.dev>
References: <105896@nixpkgs.nixlore.dev> <105896.patch.858461a04545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105896#discussion_r609584166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/copyid.nix b/pkgs/tools/networking/openssh/copyid.nix
> @@ -0,0 +1,12 @@
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +  meta = openssh.meta // {
> +    description = "A tool to copy SSH public keys to a remote machine";
> +    priority = (openssh.meta.priority or 0) - 1;
> +  };
> +} ''
> +  install -Dm 755 {${openssh},$out}/bin/ssh-copy-id
> +  installManPage ${openssh}/share/man/man1/ssh-copy-id.1.gz

```suggestion
  install -Dm 644 {${openssh},$out}/share/man/man1/ssh-copy-id.1.gz
```

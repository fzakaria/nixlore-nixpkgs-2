From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tang: create module for tang server
Date: Mon, 07 Aug 2023 22:42:51 +0000
Message-ID: <247037.rc1286437967@nixpkgs.nixlore.dev>
In-Reply-To: <247037.patch.06a867061d71@nixpkgs.nixlore.dev>
References: <247037@nixpkgs.nixlore.dev> <247037.patch.06a867061d71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247037#discussion_r1286437967
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tang.nix b/nixos/modules/services/security/tang.nix
> @@ -0,0 +1,66 @@
> [...]
> +        StandardInput = "socket";
> +        StandardOutput = "socket";
> +        StandardError = "journal";
> +        User = "tang";
> +        Group = "tang";
> +        StateDirectory = "tang";
> +        StateDirectoryMode = "700";
> +        ExecStart = "${cfg.package}/libexec/tangd /var/lib/tang";

```suggestion
        ExecStart = "${cfg.package}/libexec/tangd %S/tang";
```

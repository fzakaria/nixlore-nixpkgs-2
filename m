From: "elvetemedve" <elvetemedve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jackett: add Systemd sandboxing configuration
Date: Thu, 02 Feb 2023 13:32:44 +0000
Message-ID: <211096.rc1094536807@nixpkgs.nixlore.dev>
In-Reply-To: <211096.rc1071326529@nixpkgs.nixlore.dev>
References: <211096@nixpkgs.nixlore.dev> <211096.rc1071326529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211096#discussion_r1094536807
X-GitHub-Login: elvetemedve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jackett.nix b/nixos/modules/services/misc/jackett.nix
> @@ -60,6 +60,56 @@ in
> [...]
>          Restart = "on-failure";
> +        
> +        # Sandboxing
> +        CapabilityBoundingSet = [
> +          "CAP_NET_BIND_SERVICE"
> +        ];
> +        ExecPaths = [
> +          "${builtins.storeDir}"

I've tested the config without having the `ExecPath` option. The app does not start in that case:
```
Feb 02 14:07:28 nixos systemd[56151]: jackett.service: Failed to locate executable /nix/store/mdwnvjcbq8hl8chw09f5r80havrq003>
░░ Subject: Process /nix/store/mdwnvjcbq8hl8chw09f5r80havrq0039-jackett-0.20.2782/bin/Jackett could not be executed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The process /nix/store/mdwnvjcbq8hl8chw09f5r80havrq0039-jackett-0.20.2782/bin/Jackett could not be executed and failed.
░░ 
░░ The error number returned by this process is ERRNO.
```

When I include both the package directory and Bash (`pkgs.jackett.outPath`, `pkgs.bash.outPath`), the error message changes:
```
Feb 02 14:18:15 nixos systemd[1]: Started Jackett.
░░ Subject: A start job for unit jackett.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit jackett.service has finished successfully.
░░ 
░░ The job identifier is 23144.
Feb 02 14:18:15 nixos systemd[1]: jackett.service: Main process exited, code=exited, status=203/EXEC
░░ Subject: Unit process exited
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ An ExecStart= process belonging to unit jackett.service has exited.
░░ 
░░ The process' exit code is 'exited' and its exit status is 203.
```

On the OS level this is the error:
```
execve("/nix/store/mdwnvjcbq8hl8chw09f5r80havrq0039-jackett-0.20.2782/bin/Jackett", ["/nix/store/mdwnvjcbq8hl8chw09f5r"..., "--NoUpdates", "--DataFolder", "/mnt/storage/jackett"], 0x55e98bafa200 /* 11 vars */) = -1 EACCES (Permission denied)
```

I have no idea why that is.

From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups-pdf(-to-pdf): init
Date: Mon, 21 Nov 2022 17:27:49 +0000
Message-ID: <182360.rc1028340110@nixpkgs.nixlore.dev>
In-Reply-To: <182360.rc1027360201@nixpkgs.nixlore.dev>
References: <182360@nixpkgs.nixlore.dev> <182360.rc1027360201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182360#discussion_r1028340110
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cups-pdf.nix b/nixos/modules/services/printing/cups-pdf.nix
> @@ -0,0 +1,180 @@
> [...]
> +      ${pkgs.stdenv.shellDryRun} "$target"
> +      ${lib.getExe pkgs.shellcheck} "$target"
> +    '';
> +    text = ''
> +      #! ${pkgs.runtimeShell}
> +      exec "${config.security.wrapperDir}/cups-pdf" "$@"
> +    '';
> +  };

CUPS is looking for its backend binaries in `$CUPS_PATH/lib/cups/backend/`, but the suid wrapper is placed in `/run/wrappers/bin/cups-pdf`.  So something must redirect CUPS from the former to the latter place.  I also tried this with a symlink, i.e.

```
$CUPS_PATH/lib/cups/backend/cups-pdf -> /run/wrappers/bin/cups-pdf
```

but CUPS complains about this having insecure permissions and refuses to execute it.  Putting a suid wrapper directly into `$CUPS_PATH/lib/cups/backend/` is also not possible since that is a store path.  So apart from completely reorganizing the way CUPS finds its backend binaries, using two wrappers is the only method I can come up with.

I added a note about that implementation detail in the commit message of the corresponding commit so whoever wants to find out how I came up with this construction can look it up.

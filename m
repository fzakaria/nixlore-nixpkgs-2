From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups-pdf(-to-pdf): init
Date: Sun, 07 Aug 2022 13:32:32 +0000
Message-ID: <182360.rc939668800@nixpkgs.nixlore.dev>
In-Reply-To: <182360.patch.49a129ab4027@nixpkgs.nixlore.dev>
References: <182360@nixpkgs.nixlore.dev> <182360.patch.49a129ab4027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182360#discussion_r939668800
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cups-pdf.nix b/nixos/modules/services/printing/cups-pdf.nix
> @@ -0,0 +1,205 @@
> [...]
> +  # cups calls its backends as user `lp` (which is good!),
> +  # but cups-pdf wants to be called as `root`,
> +  # so it can change ownership of files.
> +  # We add a suid wrapper and a wrapper script
> +  # to trick cups into calling the suid wrapper.
> +
> +  # wrapper script that redirects calls to the suid wrapper
> +  wrapper = pkgs.writeTextFile {

```suggestion
  cups-pdf-to-pdf-wrapper = pkgs.writeTextFile {
```

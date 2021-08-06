From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [DRAFT] Add 1Password-GUI with BrowserHelper & KeyringHelper-Support
Date: Fri, 06 Aug 2021 21:34:08 +0000
Message-ID: <130652.rc684514812@nixpkgs.nixlore.dev>
In-Reply-To: <130652.rc683794503@nixpkgs.nixlore.dev>
References: <130652@nixpkgs.nixlore.dev> <130652.rc683794503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130652#discussion_r684514812
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/1password-gui.nix b/nixos/modules/programs/1password-gui.nix
> @@ -0,0 +1,61 @@
> [...]
> +        _1password-browser-support = {
> +          # source = "${pkgs._1password-gui.out}/share/1password/1Password-BrowserSupport";
> +          source = "${pkgs._1password-gui.out}/share/1password/1Password-BrowserSupport-Real";
> +          owner = "root";
> +          group = "onepassword";
> +          # permissions = "u+rxs,g+rxs,o+rx";
> +          # capabilities = "cap_setpcap+ep";
> +          setuid = true;

Thanks for the feedback, I removed the wrapper as I was unsure if it's needed. Do you have it working on NixOS or another distro? Do you know if browser-support does require working KeyringHelper because even without modifications (except needed patchelf) it does not unlock my browser-addon when desktop-tool is running.

From: "complexspaces" <complexspaces@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [DRAFT] Add 1Password-GUI with BrowserHelper & KeyringHelper-Support
Date: Thu, 05 Aug 2021 21:19:00 +0000
Message-ID: <130652.rc683794503@nixpkgs.nixlore.dev>
In-Reply-To: <130652.patch.a43c04578c36@nixpkgs.nixlore.dev>
References: <130652@nixpkgs.nixlore.dev> <130652.patch.a43c04578c36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130652#discussion_r683794503
X-GitHub-Login: complexspaces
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

Hi there,

This wrapper shouldn't be needed. The browser support binary has no special permissions:
![image](https://user-images.githubusercontent.com/68570223/128422417-75449d7e-40af-49d9-b826-f731fa48d81a.png)

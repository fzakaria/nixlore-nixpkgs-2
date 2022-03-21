From: "savannidgerinel" <savannidgerinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 1password-gui: 8.5.0 -> 8.6.0
Date: Mon, 21 Mar 2022 20:55:31 +0000
Message-ID: <164468.rc831535120@nixpkgs.nixlore.dev>
In-Reply-To: <164468.rc831522064@nixpkgs.nixlore.dev>
References: <164468@nixpkgs.nixlore.dev> <164468.rc831522064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164468#discussion_r831535120
X-GitHub-Login: savannidgerinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password-gui/default.nix b/pkgs/applications/misc/1password-gui/default.nix
> @@ -87,7 +97,13 @@ stdenv.mkDerivation rec {
>          --replace 'Exec=/opt/1Password/${pname}' 'Exec=${pname}'
> 
>        # Polkit file
> -      install -Dm 0644 -t $out/share/polkit-1/actions com.1password.1Password.policy
> +      if [ ! -z "$POLICY_OWNERS" ]
> +      then
> +        mkdir -p $out/share/polkit-1/actions
> +        eval "cat <<EOF

These look great! I'm going to apply all of them.

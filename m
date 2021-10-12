From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] teamviewer: fix #96633, #44307 and #97148 + 15.15.5 -> 15.18.5 -> 15.22.3
Date: Tue, 12 Oct 2021 17:40:06 +0000
Message-ID: <140076.rc727358676@nixpkgs.nixlore.dev>
In-Reply-To: <140076.patch.975ab7f3a02a@nixpkgs.nixlore.dev>
References: <140076@nixpkgs.nixlore.dev> <140076.patch.975ab7f3a02a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140076#discussion_r727358676
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
> @@ -38,6 +39,27 @@ mkDerivation rec {
> [...]
> +    install -d "$out/share/dbus-1/system.d"
> +    install -m 644 "$in_script_dir/com.teamviewer.TeamViewer.Daemon.conf" "$out/share/dbus-1/system.d"
> +
> +    install -d "$out/share/polkit-1/actions"
> +    install -m 644 "$in_script_dir/com.teamviewer.TeamViewer.policy" "$out/share/polkit-1/actions"
> +    substituteInPlace "$out/share/polkit-1/actions/com.teamviewer.TeamViewer.policy" \
> +      --replace '/opt/teamviewer/tv_bin/script/execscript' \
> +        "$out/share/teamviewer/tv_bin/script/execscript"

```suggestion
      --replace "/opt/teamviewer/tv_bin/script/execscript" "$out/share/teamviewer/tv_bin/script/execscript"
```

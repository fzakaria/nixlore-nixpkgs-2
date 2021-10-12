From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] teamviewer: fix #96633, #44307 and #97148 + 15.15.5 -> 15.18.5 -> 15.22.3
Date: Tue, 12 Oct 2021 17:39:34 +0000
Message-ID: <140076.rc727358358@nixpkgs.nixlore.dev>
In-Reply-To: <140076.patch.975ab7f3a02a@nixpkgs.nixlore.dev>
References: <140076@nixpkgs.nixlore.dev> <140076.patch.975ab7f3a02a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140076#discussion_r727358358
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
> @@ -38,6 +39,27 @@ mkDerivation rec {
> [...]
>  
> +    declare in_script_dir="./opt/teamviewer/tv_bin/script"
> +
> +    install -d "$out/share/dbus-1/services"
> +    install -m 644 "$in_script_dir/com.teamviewer.TeamViewer.service" "$out/share/dbus-1/services"
> +    substituteInPlace "$out/share/dbus-1/services/com.teamviewer.TeamViewer.service" \
> +      --replace '/opt/teamviewer/tv_bin/TeamViewer' \
> +        "$out/share/teamviewer/tv_bin/TeamViewer"

```suggestion
      --replace "/opt/teamviewer/tv_bin/TeamViewer" "$out/share/teamviewer/tv_bin/TeamViewer"
```

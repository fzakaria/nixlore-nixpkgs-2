From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadd-notification-center: 1.7.2 -> 1.7.3
Date: Tue, 19 Jan 2021 13:53:03 +0000
Message-ID: <109901.rc560190438@nixpkgs.nixlore.dev>
In-Reply-To: <109901.patch.90872de6c4f0@nixpkgs.nixlore.dev>
References: <109901@nixpkgs.nixlore.dev> <109901.patch.90872de6c4f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109901#discussion_r560190438
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/deadd-notification-center/default.nix b/pkgs/applications/misc/deadd-notification-center/default.nix
> @@ -1,47 +1,51 @@
> [...]
> +    chmod +x $out/bin/${pname}
> +
> +    sed "s|##PREFIX##|$out|g" $src/${pname}.service.in > \
> +      $out/share/dbus-1/services/com.ph-uhl.deadd.notification.service
>    '';
>  
> -  meta = with lib; {
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```

That is deprecated.

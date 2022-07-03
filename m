From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] junction: init at 1.5.0
Date: Sun, 03 Jul 2022 12:03:00 +0000
Message-ID: <180000.rc912476404@nixpkgs.nixlore.dev>
In-Reply-To: <180000.patch.7a084f4285d6@nixpkgs.nixlore.dev>
References: <180000@nixpkgs.nixlore.dev> <180000.patch.7a084f4285d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180000#discussion_r912476404
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/junction/default.nix b/pkgs/applications/misc/junction/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  postInstall = ''
> +    # autoPatchShebangs does not like "/usr/bin/env -S gjs"
> +    sed -i 's/usr\/bin\/env -S gjs/\/usr\/bin\/gjs/' $out/bin/re.sonny.Junction
> +  '';
> +
> +  meta = with lib; {
> +    description = "Junction lets you choose the application to open files and links";

Small `description` should not be self-referencing.

```suggestion
    description = "Choose the application to open files and links";
```

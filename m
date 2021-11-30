From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbimager: init at 1.0.8
Date: Tue, 30 Nov 2021 18:33:38 +0000
Message-ID: <147197.rc759556387@nixpkgs.nixlore.dev>
In-Reply-To: <147197.patch.f2bb2d0c3bc6@nixpkgs.nixlore.dev>
References: <147197@nixpkgs.nixlore.dev> <147197.patch.f2bb2d0c3bc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147197#discussion_r759556387
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/usbimager/default.nix b/pkgs/tools/misc/usbimager/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    ++ lib.optional (withUdisks) "USE_UDISKS2=yes";
> +
> +  meta = with lib; {
> +    description = "A very minimal GUI app that can write compressed disk images to USB drives";
> +    homepage = "https://gitlab.com/bztsrc/usbimager";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ vdot0x23 ];
> +    platforms = with platforms; windows ++ darwin ++ linux;

```suggestion
    platforms = platforms.all;
```
basically this is all.

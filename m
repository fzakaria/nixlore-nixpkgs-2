From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino: use gtk3
Date: Thu, 24 Dec 2020 18:22:34 +0000
Message-ID: <107530.rc548677876@nixpkgs.nixlore.dev>
In-Reply-To: <107530.patch.022d7207fa04@nixpkgs.nixlore.dev>
References: <107530@nixpkgs.nixlore.dev> <107530.patch.022d7207fa04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107530#discussion_r548677876
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/arduino/arduino-core/default.nix b/pkgs/development/arduino/arduino-core/default.nix
> @@ -29,7 +30,8 @@
>  , udev
>  }:
>  
> -assert withGui -> gtk2 != null;
> +assert withGui -> gtk3 != null;
> +assert withGui -> wrapGAppsHook != null;

```suggestion
assert withGui -> gtk3 != null && wrapGAppsHook != null;
```
A one-liner is cleaner & easier to understand

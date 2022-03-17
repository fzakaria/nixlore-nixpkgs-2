From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wrap-gapps-hook: don't add data directories of icon dependencies into XDG_DATA_DIRS
Date: Thu, 17 Mar 2022 06:16:27 +0000
Message-ID: <163623.rc828785724@nixpkgs.nixlore.dev>
In-Reply-To: <163623.rc824271741@nixpkgs.nixlore.dev>
References: <163623@nixpkgs.nixlore.dev> <163623.rc824271741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163623#discussion_r828785724
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gnome.section.md b/doc/languages-frameworks/gnome.section.md
> @@ -40,12 +40,6 @@ Unlike other libraries mentioned in this section, GdkPixbuf only supports a sing
>  
>  `gdk-pixbuf` contains [a setup hook](#ssec-gnome-hooks-gdk-pixbuf) that sets `GDK_PIXBUF_MODULE_FILE` from dependencies but as mentioned in further section, it is pretty limited. Loaders should propagate this setup hook.
>  
> -### Icons {#ssec-gnome-icons}

Yeah, it meant `relying on wrapper (specifically, on picking up an icon theme from buildInputs into the wrapper)`. Currently it is ordered 1. describe hook 2. mention rare exception 3. mention why it is not used as one might expect. Going from general to specifice (i.e. swapping 2. and 3. makes more sense to me). Though I agree that the wording could be better.

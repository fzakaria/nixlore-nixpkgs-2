From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emojipick: init at 2021-01-27
Date: Fri, 25 Feb 2022 10:37:35 +0000
Message-ID: <158187.rc814660451@nixpkgs.nixlore.dev>
In-Reply-To: <158187.patch.32683db80d13@nixpkgs.nixlore.dev>
References: <158187@nixpkgs.nixlore.dev> <158187.patch.32683db80d13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158187#discussion_r814660451
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/emojipick/default.nix b/pkgs/applications/misc/emojipick/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +      --replace "font_family='\"Noto Color Emoji\"'" "font_family='\"${emojipick-font-family}\"'" \
> +      --replace 'font_size="18"' 'font_size="${emojipick-font-size}"' \
> +      ${optionalString emojipick-use-rofi "--replace 'rofi ' '${rofi}/bin/rofi '"} \
> +      --replace notify-send ${libnotify}/bin/notify-send
> +
> +  '';
> +
> +  buildInputs = with lib.lists; [

```suggestion
  buildInputs = [
```
unused

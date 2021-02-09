From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/libinput: change mouse device defaults
Date: Tue, 09 Feb 2021 13:07:23 +0000
Message-ID: <110350.c775922305@nixpkgs.nixlore.dev>
In-Reply-To: <110350@nixpkgs.nixlore.dev>
References: <110350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110350#issuecomment-775922305
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I find the `mkDefaultForDevice` approach a little awkward. Maybe prefer only defining the relevant options for the given type, i.e. remove `scrollMethod`, `tapping`, and `tappingDragLock` from `mkConfigForDevice` and add them only to the touchpad further down:
> 
> ```
> mouse = mkConfigForDevice "mouse";
> touchpad = (mkConfigForDevice "touchpad") // {
>   scrollMethod = mkOption {…};
>   tapping = mkOption {…};
>   tappingDragLock = mkOption {…};
> };
> ```

I did it like this because accordingly to libinput documentation it hint that those options can also make sense in some exotic peripherals (maybe a mouse with a touch surface like a Apple Magic Mouse, for example). So I decided to hide them instead of removing them, so if the user has some of those exotic devices they can still use those options if needed.

I can remove the `mkDefaultForDevice` though and simply put the code directly in the options since even I thought that the code seems convoluted right now.

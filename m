From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libhelium
Date: Fri, 25 Aug 2023 08:43:23 +0000
Message-ID: <250997.c1692998490@nixpkgs.nixlore.dev>
In-Reply-To: <250997@nixpkgs.nixlore.dev>
References: <250997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250997#issuecomment-1692998490
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I'm forced to use tau-helium-gtk-theme again

Ugh, so what is the issue right now (what is expected and what is not expected and what do you wish to achieve)? The app looks quite good on https://github.com/Ashvith10/nixpkgs/commit/0cbf362922d698804536635ce13ded6730b061b0.

> I've added the tau-helium-gtk-theme in the buildInputs in libhelium, and I was expecting that gappsWrapperArgs would work the fine if I add libhelium as a buildInputs dependency for skiff-desktop

This shouldn't work I think. If skiff-desktop hardcodes GTK theme, then passing the theme to `XDG_DATA_DIRS` in its `gappsWrapperArgs` should be enough, if libhelium hardcodes GTK theme, personally I will probably do:

```vala
var data_dirs = Environment.get_variable ("XDG_DATA_DIRS");
Environment.set_variable ("XDG_DATA_DIRS", "%s:%s".printf ("/path/to/your/theme/share", data_dirs), true);
```

(I imagine putting this before `base.startup ();`, but this probably will be best to ask upstream for suggestions)

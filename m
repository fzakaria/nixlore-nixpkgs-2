From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libhelium
Date: Fri, 25 Aug 2023 08:51:52 +0000
Message-ID: <250997.c1693012015@nixpkgs.nixlore.dev>
In-Reply-To: <250997@nixpkgs.nixlore.dev>
References: <250997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250997#issuecomment-1693012015
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobby285271 thanks for the response. I'll try to simplify what I'm asking about  - maybe I am in the wrong here, but I've already done:
```nix
preFixup = ''
  gappsWrapperArgs+=(
    --prefix XDG_DATA_DIRS : "${tau-helium-gtk-theme}/share"
  )
'';
```
in the **libhelium** Nix file, then can I do something like:
```nix
preFixup = ''
  gappsWrapperArgs+=(
    --prefix XDG_DATA_DIRS : "${libhelium}/share"
  )
'';
```
in **skiff-desktop** instead of having to re-define:
```nix
```nix
preFixup = ''
  gappsWrapperArgs+=(
    --prefix XDG_DATA_DIRS : "${tau-helium-gtk-theme}/share"
  )
'';
```
?

Yes, you're right - libhelium is supposed to be the `buildInput`, wherein, it enforces the theme at runtime through it's `tau-helium-gtk-theme` dependency.

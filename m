From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/libinput: separate settings by mouse/touchpad
Date: Tue, 12 Jan 2021 01:47:07 +0000
Message-ID: <108909.rc555458053@nixpkgs.nixlore.dev>
In-Reply-To: <108909.patch.cd15b3a30a6f@nixpkgs.nixlore.dev>
References: <108909@nixpkgs.nixlore.dev> <108909.patch.cd15b3a30a6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108909#discussion_r555458053
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/hardware/libinput.nix b/nixos/modules/services/x11/hardware/libinput.nix
> @@ -212,32 +256,10 @@ in {
> [...]
> -          Option "SendEventsMode" "${cfg.sendEventsMode}"
> -          Option "Tapping" "${xorgBool cfg.tapping}"
> -          Option "TappingDragLock" "${xorgBool cfg.tappingDragLock}"
> -          Option "DisableWhileTyping" "${xorgBool cfg.disableWhileTyping}"
> -          ${cfg.additionalOptions}
> -        EndSection
> -      '';
> +    services.xserver.inputClassSections = [

As a side effect of using `inputClassSections` instead of `config` here, this now works as it should:

```nix
{
    xserver = {
      enable = true;
      libinput = {
        enable = true;
        mouse = {
          naturalScrolling = true;
        };
      };
    };

    inputClassSections = [
      ''
        Identifier "natural scrolling"
        MatchIsPointer "on"
        Option "NaturalScrolling" "on"
      ''
    ];
}
```

You will have Natural Scrolling in a mouse in this case.

And while this may be strange, it is important to cover the cases like PR #90635 (that was reverted later). So even if we set something by default in mouse/touchpad, the user can always overwrite (this is isn't true nowadays since you can't overwrite a `config` with `inputClassSections`).

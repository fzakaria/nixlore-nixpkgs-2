From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zig.hook` probably shouldn't rely on `-Dcpu=baseline`
Date: Mon, 07 Aug 2023 13:12:50 +0000
Message-ID: <247719.c1667835280@nixpkgs.nixlore.dev>
In-Reply-To: <247719@nixpkgs.nixlore.dev>
References: <247719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247719#issuecomment-1667835280
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry, I must have missed the comment here:
https://github.com/NixOS/nixpkgs/blob/6acf0bf645f8826940bc7aca9efd46fbdae69eae/pkgs/development/compilers/zig/setup-hook.sh#L3-L21

>Hopefully they [the necessary features] will be implemented in future releases of Zig. When this happens, this flagset should be revisited accordingly.

With this in mind, I guess my issue is kind of meaningless because it's true that the code will have to change in the foreseeable future and people can worry about it then.

But sure, let me rephrase what I was trying to say. I think it would still be more preferable to properly pass a target triple than relying on `-Dcpu=baseline`. I'm not quite sure how cross-compilation works on Nix (still trying to figure out https://nixos.org/manual/nixpkgs/stable/#chap-cross), but wouldn't `-Dcpu=baseline` cross-compile use the `buildPlatform` instead of the `hostPlatform` as the target and thus always fail?

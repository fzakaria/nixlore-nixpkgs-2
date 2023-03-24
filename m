From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-user-dirs is currently broken (Freedesktop, NixOS desktop)
Date: Fri, 24 Mar 2023 16:52:23 +0000
Message-ID: <221604.c1483114578@nixpkgs.nixlore.dev>
In-Reply-To: <221604@nixpkgs.nixlore.dev>
References: <221604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221604#issuecomment-1483114578
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for detailed information. I know about existence of home manager and difference between `user-dirs.defaults` and `user-dirs.dirs`. 
My issue is different: stock or modified settings in `user-dirs.defaults` are ignored on Plasma, this is likely due to Plasma currently preferring to just output a Desktop entry, (undocumented-ly) expecting user to add  `xdg-user-dirs-update` manually to autoexec or through any other form of invocation.

I imagine other desktops might prefer similar behavior (disable xdg, limit xdg to just Desktop folder, full xdg), hence I created #222904.

Of course, the other method is to write the whole issue into NixOS manual so user decides what to add, but this will keep behavior inconsisent across desktops.

Ideally all desktops must add autoexec to `xdg-user-dirs-update` by default, which then acts based upon the policy in #222904 (as far as I see it, you milage may vary).

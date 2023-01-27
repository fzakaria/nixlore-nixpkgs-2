From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: multiple windows of nemo closing together, turns out to be crashed
Date: Fri, 27 Jan 2023 10:31:08 +0000
Message-ID: <212740.c1406311334@nixpkgs.nixlore.dev>
In-Reply-To: <212740@nixpkgs.nixlore.dev>
References: <212740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212740#issuecomment-1406311334
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was not able to properly test this right now (sorry :bowing_woman:), but here are some random things you can try:
>
> - See if you can reproduce this with nautilus, thunar, also some old version of nemo, some old nixpkgs checkouts, ... If you find it previously working, a bisect point will be appreciated.
> - Install debug symbols and reproduce the crash, not tested but should be something like:
>
>   ```nix
>   { pkgs }:
>   {
>     environment.systemPackages = with pkgs; [
>       gdb
>       glib
>       cinnamon.nemo
>     ];
>   
>     environment.enableDebugInfo = true;
>   
>     nixpkgs.overlays = [
>       (final: prev: {
>         cinnamon = prev.cinnamon.overrideScope' (cfinal: cprev: {
>           nemo = cprev.nemo.overrideAttrs (attrs: {
>             separateDebugInfo = true;
>           });
>         });
>       })
>     ];
>   }
>   ```
>
>   Then get list of crashes with `coredumpctl`, run `coredumpctl gdb <pid>` and enter `bt full`.
>
> - Based on the above step, try to patch away (remove) some of the lines in [`nemo_window_slot_dispose`](https://github.com/linuxmint/nemo/blob/5.6.3/src/nemo-window-slot.c#L376-L442) according to your stack trace and try reproduce the issue, you can also e.g. try swapping the order they distroy widgets to see if it matters.
>
> Sorry I have no idea how killactive "closes" a window, is that the only way to trigger the crash? Did you spot the crash when closing nemo normally, i.e. clicking 文件 (File) -> 关闭全部窗口 (Close All Windows) and/or 文件 (File) -> 关闭 (Close)?

Sorry I haven't got time to debug it, but I've tested with "close all windows" or "close" several times, they didn't crash and "close" works correctly.

Thunar don't (since it doesn't share the same pid across windows?), and nautilus refuses to open a second window when one exists.

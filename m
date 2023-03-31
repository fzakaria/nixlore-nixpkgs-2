From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {ibus,fcitx5}-rime: Refactor RIME data support
Date: Fri, 31 Mar 2023 15:50:09 +0000
Message-ID: <224042.c1492177849@nixpkgs.nixlore.dev>
In-Reply-To: <224042@nixpkgs.nixlore.dev>
References: <224042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224042#issuecomment-1492177849
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any RIME data packaged in nixpkgs, apart from `rime-data` (As a metric whether there would be a lot of users affected by this)?

Only two: `rime-data` and `brise`, the latter is deprecated.

There are two tiny breaking changes to users who only use `nixpkgs`:
1. `fcitx5-rime` users need to remove `i18n.inputMethod.fcitx5.enableRimeData = true` from their configuration.
2. `ibus-rime`'s rime-data `ibus_rime.yaml` is not loaded before this change. As a workaround, some users are using a `.config/ibus/rime/ibus_rime.yaml` user rime data file to customize `ibus-rime`. With this change, `ibus_rime.yaml` will be properly loaded, users need to use a `.config/ibus/rime/ibus_rime.custom.yaml` file instead to customize `ibus-rime`.

   ibus_rime.yaml```yaml
   # ibus-rime configuration
   
   config_version: '1.0'
   
   style:
     # candidate list orientation (false|true).
     horizontal: false
   
     # embed preedit text in the input field (false|true).
     inline_preedit: true

     # `preedit_style` specifies what to display as inline preedit text.
     # display inline the input under conversion.
     preedit_style: composition
     # preview the converted text.
     # preedit_style: preview

     # `cursor_type` specifies where the inline cursor is located.
     # inline cursor is at the insertion point.
     cursor_type: insert
     # inline cursor is at the beginning of text under conversion.
     # cursor_type: select

     # built-in color schemes for highlighting the portion of inline preedit text
     # that needs focus. (null|aqua|azure|ink|luna)
     # by default highlighting color is not used.
     color_scheme: ~
     # color_scheme: aqua
   ```
   `fcitx5-rime` users do not have this problem because `fcitx5-rime`'s rime data is almost empty...

   fcitx5.yaml```yaml
   # Fcitx5 settings
   # encoding: utf-8

   config_version: "0.22"

   app_options: {}
   ```
> And how long does the rebuild take for something like a github action runner?

I tried build the two packages using 1 and 2 threads on my laptop, my CPU is Intel i5-1240P under the `balance_power` HWP.EPP hint.

|               | 1      | 2     |
|---------------|--------|-------|
| `ibus-rime`   | 2.93s  | 2.63s |
| `fcitx5-rime` | 11.43s | 7.65s |
```console
$ command time nix build .#ibus-engines.rime --rebuild --cores 1
0.07user 0.16system 0:02.93elapsed 8%CPU (0avgtext+0avgdata 25024maxresident)k
0inputs+0outputs (0major+6036minor)pagefaults 0swaps
$ command time nix build .#ibus-engines.rime --rebuild --cores 2
0.06user 0.17system 0:02.63elapsed 9%CPU (0avgtext+0avgdata 25600maxresident)k
0inputs+160outputs (0major+6032minor)pagefaults 0swaps
$ command time nix build .#fcitx5-rime --rebuild --cores 1
0.09user 0.18system 0:11.43elapsed 2%CPU (0avgtext+0avgdata 24832maxresident)k
0inputs+0outputs (0major+6036minor)pagefaults 0swaps
$ command time nix build .#fcitx5-rime --rebuild --cores 2
0.08user 0.20system 0:07.65elapsed 3%CPU (0avgtext+0avgdata 25236maxresident)k
0inputs+0outputs (0major+6069minor)pagefaults 0swaps
```

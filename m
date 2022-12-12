From: "justanotherariel" <justanotherariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: leftwm: doesn't register HotKeys
Date: Mon, 12 Dec 2022 22:39:52 +0000
Message-ID: <205847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205847
X-GitHub-Login: justanotherariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After installing LeftWM via the `services.xserver.windowManager.leftwm.enable` and launching it via LightDM, it doesn't register any Hotkeys. I tried launching the new `lefthk-worker` manually, but it neither changes the result nor produces any error messages. The log in journald was not helpful in determining the problem to me, but I will attach it below. It repeats a while longer, probably because of my attempts to start `lefthk-worker` manually.
```
Dec 12 20:40:40 nixos-vm lefthk-worker[1181]: lefthk-worker booted!
Dec 12 20:40:40 nixos-vm leftwm-worker[1180]: Loading config file
Dec 12 20:40:40 nixos-vm leftwm-worker[1180]: Config file '/home/ariel/.config/leftwm/config.ron' found.
Dec 12 20:40:40 nixos-vm lefthk-worker[1181]: Loading config file
Dec 12 20:40:40 nixos-vm lefthk-worker[1181]: Config file '/home/ariel/.config/leftwm/config.ron' found.
Dec 12 20:40:40 nixos-vm leftwm-worker[1180]: Refresh Rate: 60
Dec 12 20:40:40 nixos-vm leftwm-worker[1180]: Cannot open old state: No such file or directory (os error 2)
Dec 12 20:41:56 nixos-vm lefthk-worker[2089]: lefthk-worker booted!
Dec 12 20:41:56 nixos-vm lefthk-worker[2089]: Loading config file
Dec 12 20:41:56 nixos-vm lefthk-worker[2089]: Config file '/home/ariel/.config/leftwm/config.ron' found.
Dec 12 20:42:54 nixos-vm leftwm-worker[1110]: leftwm-worker booted!
Dec 12 20:42:54 nixos-vm lefthk-worker[1111]: lefthk-worker booted!
Dec 12 20:42:54 nixos-vm leftwm-worker[1110]: Loading config file
Dec 12 20:42:54 nixos-vm leftwm-worker[1110]: Config file '/home/ariel/.config/leftwm/config.ron' found.
Dec 12 20:42:54 nixos-vm lefthk-worker[1111]: Loading config file
Dec 12 20:42:54 nixos-vm lefthk-worker[1111]: Config file '/home/ariel/.config/leftwm/config.ron' found.
Dec 12 20:42:54 nixos-vm leftwm-worker[1110]: Refresh Rate: 60
Dec 12 20:42:54 nixos-vm leftwm-worker[1110]: Cannot open old state: No such file or directory (os error 2)
Dec 12 20:43:05 nixos-vm lefthk-worker[1685]: lefthk-worker booted!
Dec 12 20:43:05 nixos-vm lefthk-worker[1685]: Loading config file
Dec 12 20:43:05 nixos-vm lefthk-worker[1685]: Config file '/home/ariel/.config/leftwm/config.ron' found.
Dec 12 20:43:16 nixos-vm lefthk-worker[1770]: lefthk-worker booted!
Dec 12 20:43:16 nixos-vm lefthk-worker[1770]: Loading config file
Dec 12 20:43:16 nixos-vm lefthk-worker[1770]: Config file '/home/ariel/.config/leftwm/config.ron' found.
Dec 12 20:58:23 nixos-vm leftwm-worker[1173]: leftwm-worker booted!
Dec 12 20:58:23 nixos-vm leftwm-worker[1173]: Loading config file
Dec 12 20:58:23 nixos-vm leftwm-worker[1173]: Config file '/home/ariel/.config/leftwm/config.ron' found.
Dec 12 20:58:23 nixos-vm lefthk-worker[1174]: lefthk-worker booted!
Dec 12 20:58:23 nixos-vm lefthk-worker[1174]: Loading config file
Dec 12 20:58:23 nixos-vm lefthk-worker[1174]: Config file '/home/ariel/.config/leftwm/config.ron' found.
Dec 12 20:58:23 nixos-vm leftwm-worker[1173]: Refresh Rate: 60
Dec 12 20:58:23 nixos-vm leftwm-worker[1173]: Cannot open old state: No such file or directory (os error 2)
...
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Setup LeftWM and LightDM
```
config.services.xserver = {
  enable = true;

  # DisplayManager
  displayManager.lightdm.enable = true;

  # WindowManager
  windowManager.leftwm.enable = true;
};
```
2. Install a program to launch (i.e. Alacritty)
3. Create  a config.ron and a keyboard shortcut to this program. Default LeftWM Config:
```
//  _        ___                                      ___ _
// | |      / __)_                                   / __|_)
// | | ____| |__| |_ _ _ _ ____      ____ ___  ____ | |__ _  ____    ____ ___  ____
// | |/ _  )  __)  _) | | |    \    / ___) _ \|  _ \|  __) |/ _  |  / ___) _ \|  _ \
// | ( (/ /| |  | |_| | | | | | |  ( (__| |_| | | | | |  | ( ( | |_| |  | |_| | | | |
// |_|\____)_|   \___)____|_|_|_|   \____)___/|_| |_|_|  |_|\_|| (_)_|   \___/|_| |_|
// A WindowManager for Adventurers                         (____/
// For info about configuration please visit https://github.com/leftwm/leftwm/wiki

#![enable(implicit_some)]
(
    modkey: "Mod4",
    mousekey: "Mod4",
    workspaces: [],
    tags: [
        "1",
        "2",
        "3",
        "4",
        "5",
        "6",
        "7",
        "8",
        "9",
    ],
    max_window_width: None,
    layouts: [
        MainAndVertStack,
        MainAndHorizontalStack,
        MainAndDeck,
        GridHorizontal,
        EvenHorizontal,
        EvenVertical,
        Fibonacci,
        LeftMain,
        CenterMain,
        CenterMainBalanced,
        CenterMainFluid,
        Monocle,
        RightWiderLeftStack,
        LeftWiderRightStack,
    ],
    layout_mode: Workspace,
    insert_behavior: Bottom,
    scratchpad: [
        (name: "Alacritty", value: "alacritty", x: 860, y: 390, height: 300, width: 200),
    ],
    window_rules: [],
    disable_current_tag_swap: false,
    disable_tile_drag: false,
    disable_window_snap: true,
    focus_behaviour: Sloppy,
    focus_new_windows: true,
    sloppy_mouse_follows_focus: true,
    keybind: [
        (command: Execute, value: "dmenu_run", modifier: ["modkey"], key: "p"),
        (command: Execute, value: "alacritty", modifier: ["modkey", "Shift"], key: "Return"),
        (command: CloseWindow, value: "", modifier: ["modkey", "Shift"], key: "q"),
        (command: SoftReload, value: "", modifier: ["modkey", "Shift"], key: "r"),
        (command: Execute, value: "loginctl kill-session $XDG_SESSION_ID", modifier: ["modkey", "Shift"], key: "x"),
        (command: Execute, value: "slock", modifier: ["modkey", "Control"], key: "l"),
        (command: MoveToLastWorkspace, value: "", modifier: ["modkey", "Shift"], key: "w"),
        (command: SwapTags, value: "", modifier: ["modkey"], key: "w"),
        (command: MoveWindowUp, value: "", modifier: ["modkey", "Shift"], key: "k"),
        (command: MoveWindowDown, value: "", modifier: ["modkey", "Shift"], key: "j"),
        (command: MoveWindowTop, value: "", modifier: ["modkey"], key: "Return"),
        (command: FocusWindowUp, value: "", modifier: ["modkey"], key: "k"),
        (command: FocusWindowDown, value: "", modifier: ["modkey"], key: "j"),
        (command: NextLayout, value: "", modifier: ["modkey", "Control"], key: "k"),
        (command: PreviousLayout, value: "", modifier: ["modkey", "Control"], key: "j"),
        (command: FocusWorkspaceNext, value: "", modifier: ["modkey"], key: "l"),
        (command: FocusWorkspacePrevious, value: "", modifier: ["modkey"], key: "h"),
        (command: MoveWindowUp, value: "", modifier: ["modkey", "Shift"], key: "Up"),
        (command: MoveWindowDown, value: "", modifier: ["modkey", "Shift"], key: "Down"),
        (command: FocusWindowUp, value: "", modifier: ["modkey"], key: "Up"),
        (command: FocusWindowDown, value: "", modifier: ["modkey"], key: "Down"),
        (command: NextLayout, value: "", modifier: ["modkey", "Control"], key: "Up"),
        (command: PreviousLayout, value: "", modifier: ["modkey", "Control"], key: "Down"),
        (command: FocusWorkspaceNext, value: "", modifier: ["modkey"], key: "Right"),
        (command: FocusWorkspacePrevious, value: "", modifier: ["modkey"], key: "Left"),
        (command: GotoTag, value: "1", modifier: ["modkey"], key: "1"),
        (command: GotoTag, value: "2", modifier: ["modkey"], key: "2"),
        (command: GotoTag, value: "3", modifier: ["modkey"], key: "3"),
        (command: GotoTag, value: "4", modifier: ["modkey"], key: "4"),
        (command: GotoTag, value: "5", modifier: ["modkey"], key: "5"),
        (command: GotoTag, value: "6", modifier: ["modkey"], key: "6"),
        (command: GotoTag, value: "7", modifier: ["modkey"], key: "7"),
        (command: GotoTag, value: "8", modifier: ["modkey"], key: "8"),
        (command: GotoTag, value: "9", modifier: ["modkey"], key: "9"),
        (command: MoveToTag, value: "1", modifier: ["modkey", "Shift"], key: "1"),
        (command: MoveToTag, value: "2", modifier: ["modkey", "Shift"], key: "2"),
        (command: MoveToTag, value: "3", modifier: ["modkey", "Shift"], key: "3"),
        (command: MoveToTag, value: "4", modifier: ["modkey", "Shift"], key: "4"),
        (command: MoveToTag, value: "5", modifier: ["modkey", "Shift"], key: "5"),
        (command: MoveToTag, value: "6", modifier: ["modkey", "Shift"], key: "6"),
        (command: MoveToTag, value: "7", modifier: ["modkey", "Shift"], key: "7"),
        (command: MoveToTag, value: "8", modifier: ["modkey", "Shift"], key: "8"),
        (command: MoveToTag, value: "9", modifier: ["modkey", "Shift"], key: "9"),
    ],
    state_path: None,
)
```
2. Log in
5. Try to use Hotkeys (i.e. Mod4 (Windows Key) + Shift + Enter) and check if LeftWM responds to input (i.e. open Alacritty).

### Expected behavior
Alacritty should open. Sadly it doesn't. I tried out many more ways to see if any HotKey was working, but I couldn't find a single one. I also ran 'showkey', just to make sure, my Mod4 Button reached inside the VM. It registers, but LeftWM doesn't respond to it.

### Additional context
At first, I thought I was an isolated case, as I didn't find any other information and suspected that I borked my configuration. Recently I found a thread on [Reddit](https://www.reddit.com/r/NixOS/comments/zhdre0/how_to_get_leftwm_running/) and [NixOS Discourse](https://discourse.nixos.org/t/troubles-getting-leftwm-running/23889), though, experiencing the same behavior. Thus I am inclined to believe, that this may be a NixOS Package problem, as I couldn't find any information regarding this bug anywhere else. It may have something to do with Version 0.4 - [lefthk-worker (hk=hotkey) got introduced](https://github.com/leftwm/leftwm/releases/tag/0.4.0).

### Notify maintainers
No mainters listed. Last one to change anything (excluding bot or treewide changes) were: @Mic92, @nagy, @mschneiderwng

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Not sure if it is important, but I am running NixOS in a VirtualMachine currently (QEMU).
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/jkv35nzx1nh8g0d5p94k8i4zjg8j8i37-nix-info
copying path '/nix/store/jkv35nzx1nh8g0d5p94k8i4zjg8j8i37-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.9, NixOS, 23.05 (Stoat), 23.05.20221127.a115bb9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"home-manager, nixos-22.05"`
 - channels(ariel): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205847

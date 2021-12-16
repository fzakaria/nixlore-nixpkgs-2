From: "peterwilli" <peterwilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system-tray-extensions: init at 0.1
Date: Thu, 16 Dec 2021 20:19:57 +0000
Message-ID: <150945.rc770894033@nixpkgs.nixlore.dev>
In-Reply-To: <150945.rc770724891@nixpkgs.nixlore.dev>
References: <150945@nixpkgs.nixlore.dev> <150945.rc770724891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150945#discussion_r770894033
X-GitHub-Login: peterwilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/linux-laptop-system-tray-extensions/state.patch b/pkgs/os-specific/linux/linux-laptop-system-tray-extensions/state.patch
> @@ -0,0 +1,11 @@
> +--- a/modules/Core/main.py     2021-12-14 23:16:06.182256726 +0100
> ++++ b/modules/Core/main.py     2021-12-15 22:43:37.415008227 +0100
> +@@ -178,7 +178,7 @@
> +         self.exit_code = 0
> + 
> +         # init state manager
> +-        self.state_manager = StateManager(filename=self.project_path + "/state.json")
> ++        self.state_manager = StateManager(filename=os.path.expanduser("~") + "/.local/ste/state.json")

I tried this, and it still works (`XDG_STATE_HOME` isn't set over here, but your suggestion falls back to `os.path.expanduser("~")`). What's the purpose of `XDG_STATE_HOME`? It sounds like it's made specifically for referring to this state folder. I made the default path `/.local/ste/state.json` because otherwise STE would write the user-settings to the project root (which is read-only in NixOS as it's under `/nix/store`).

If we want users to choose their own location for storing this program's settings, wouldn't it be better to make a less "generic" named env var like `STE_CONFIG_PATH`? It sounds like `XDG_STATE_HOME` is something we can easily conflict with if another package or application uses this var.

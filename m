From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system-tray-extensions: init at 0.1
Date: Thu, 16 Dec 2021 16:41:26 +0000
Message-ID: <150945.rc770724891@nixpkgs.nixlore.dev>
In-Reply-To: <150945.patch.6f4663ef70a7@nixpkgs.nixlore.dev>
References: <150945@nixpkgs.nixlore.dev> <150945.patch.6f4663ef70a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150945#discussion_r770724891
X-GitHub-Login: balsoft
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

Maybe make this more properly XDG?

```suggestion
+        self.state_manager = StateManager(filename=os.getenv("XDG_STATE_HOME", os.path.expanduser("~") + "/.local/state") + "/ste/state.json")
```

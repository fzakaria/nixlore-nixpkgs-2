From: "peterwilli" <peterwilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system-tray-extensions: init at 0.1
Date: Thu, 16 Dec 2021 22:03:03 +0000
Message-ID: <150945.rc770951031@nixpkgs.nixlore.dev>
In-Reply-To: <150945.rc770724891@nixpkgs.nixlore.dev>
References: <150945@nixpkgs.nixlore.dev> <150945.rc770724891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150945#discussion_r770951031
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

> `XDG_STATE_HOME` is expected to be used by various packages. See https://specifications.freedesktop.org/basedir-spec/latest/ar01s03.html for the xdg spec with respect to env vars.
> 
> Using `~/.local/ste` doesn't fit with XDG. XDG doesn't have applications place files/dirs directly into `.local`, but instead wants them to use subdirs in `.local` (like `state`) depending on the use case of files/dirs.

Thanks a lot for clarifying, the "_STATE_" part confused as I thought it was named after the "state" folder in this package.

**Edit**: holy f*ck it's worse than I thought, apparently `$HOME/.local/state` is a thing reserved by XDG already. That's quite a coincidence. I think in this case we might go a little further than just having a conditional env var. It's getting late here, will check back tomorrow!

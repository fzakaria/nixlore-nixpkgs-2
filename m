From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gnome.gnome-nettool:_3.8.1_=E2=86=92_42.0?=
Date: Thu, 07 Apr 2022 16:04:30 +0000
Message-ID: <167725.rc845311619@nixpkgs.nixlore.dev>
In-Reply-To: <167725.rc845268359@nixpkgs.nixlore.dev>
References: <167725@nixpkgs.nixlore.dev> <167725.rc845268359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167725#discussion_r845311619
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/apps/gnome-nettool/default.nix b/pkgs/desktops/gnome/apps/gnome-nettool/default.nix
> @@ -1,36 +1,71 @@
> [...]
> -    gtk3 wrapGAppsHook libgtop intltool itstool libxml2
> -    gnome.adwaita-icon-theme
> +    glib
> +    gtk3
> +    libgtop
>    ];
>  
> -  propagatedUserEnvPkgs = [ nmap inetutils ];

By checking the diff for `src/` I think actually no tools are added/deleted in the release.

By `grep -nr 'util_find_program'` I saw:

```
ChangeLog:462:	* src/utils.c (util_find_program_dialog): Fixed #154069
ChangeLog:1561:	* utils.c (util_find_program_dialog): Verify if the parent
ChangeLog:1709:		util_find_program_dialog, util_tree_model_to_string,
ChangeLog:1710:		util_find_program_in_path, my_strchrnul.
src/callbacks.c:147:		network_tool_path = util_find_program_in_path ("nm-connection-editor", NULL);
src/callbacks.c:151:			network_tool_path = util_find_program_in_path ("network-admin", NULL);
src/finger.c:83:	program = util_find_program_in_path ("finger", NULL);
src/finger.c:86:		program = util_find_program_dialog ("pinky", NULL);
src/info.c:335:	network_tool_path = util_find_program_in_path ("nm-connection-editor", NULL);
src/info.c:337:		network_tool_path = util_find_program_in_path ("network-admin", NULL);
src/lookup.c:101:	program = util_find_program_dialog ("dig", parent);
src/netstat.c:199:	program = util_find_program_dialog ("netstat", parent);
src/ping.c:301:		program = util_find_program_dialog ("ping", parent);
src/ping.c:304:		program = util_find_program_dialog ("ping6", parent);
src/scan.c:77:	program = util_find_program_dialog ("nmap", parent);
src/traceroute.c:79:		program = util_find_program_in_path ("tracepath", NULL);
src/traceroute.c:91:		program = util_find_program_in_path ("tcptraceroute", NULL);
src/traceroute.c:96:			program = util_find_program_dialog ("traceroute", parent);
src/traceroute.c:102:		program = util_find_program_in_path ("tracepath6", NULL);
src/traceroute.c:108:			program = util_find_program_dialog ("traceroute6", parent);
src/utils.c:72:util_find_program_in_path (const gchar * program, const gchar * path)
src/utils.c:220:util_find_program_dialog (gchar * program, GtkWidget *parent) {
src/utils.c:229:	result = util_find_program_in_path (program, my_path);
src/utils.h:38:gchar * util_find_program_in_path (const gchar * program, const gchar * path);
src/utils.h:39:gchar * util_find_program_dialog (gchar * program, GtkWidget *parent);
src/whois.c:76:	program = util_find_program_dialog ("whois", parent);
```

I am actually not sure if I should add all of them to PATH, and I am also not sure which pacakge I should use (for example ping6 and tracepath6 is removed in iputils in https://github.com/NixOS/nixpkgs/pull/22822 (year 2017?))

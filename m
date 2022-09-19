From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freedroidrpg: remove build-time flags embedding into binary
Date: Mon, 19 Sep 2022 13:18:37 +0000
Message-ID: <191810.rc974238047@nixpkgs.nixlore.dev>
In-Reply-To: <191810.patch.02ba9a3d60c6@nixpkgs.nixlore.dev>
References: <191810@nixpkgs.nixlore.dev> <191810.patch.02ba9a3d60c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191810#discussion_r974238047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/freedroidrpg/drop-build-deps.patch b/pkgs/games/freedroidrpg/drop-build-deps.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/src/savestruct_internal.c
> ++++ b/src/savestruct_internal.c
> +@@ -486,8 +486,6 @@ void save_game_data(struct auto_string *strout)
> + 	autostr_append(strout,
> + 		"SAVEGAME: %s %s %s;sizeof(tux_t)=%d;sizeof(enemy)=%d;sizeof(bullet)=%d;MAXBULLETS=%d\n",
> + 		SAVEGAME_VERSION, SAVEGAME_REVISION, VERSION, (int)sizeof(tux_t), (int)sizeof(enemy), (int)sizeof(bullet), (int)MAXBULLETS);
> +-	autostr_append(strout, "BUILD_CFLAGS: %s\n", BUILD_CFLAGS);
> +-	autostr_append(strout, "BUILD_LDFLAGS: %s\n", BUILD_LDFLAGS);

```suggestion
-	autostr_append(strout, "BUILD_CFLAGS: %s\n", BUILD_CFLAGS);
-	autostr_append(strout, "BUILD_LDFLAGS: %s\n", BUILD_LDFLAGS);
+	autostr_append(strout, "BUILD_CFLAGS: <ommited>\n");
+	autostr_append(strout, "BUILD_LDFLAGS: <ommited>\n");
```
this maybe creates less confusion when searching for those strings

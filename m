From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sun, 30 Jul 2023 23:19:45 +0000
Message-ID: <177578.c1657291108@nixpkgs.nixlore.dev>
In-Reply-To: <177578@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#issuecomment-1657291108
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, the changes have been made.  Here is what I'd suggest for testing this on aarch64:

1) Get godot3 building.
2) Clone https://github.com/godotengine/godot-demo-projects, and checkout branch 3.5.
3) Run godot3 and confirm that it starts without any library load errors.
4) Within godot, you should be presented with a "Local Projects" screen.  Click the Import button on the right, and select the godot-demo-projects/2d/dodge_the_creeps/project.godot file.  When that project is open, hit F5 (or click the Play button in the top right) to run the game.  This particular game has a Start button that you can click to start a round.  Confirm that it's playable and that there's music playing (the music doesn't start until the round starts).
5) Build godot3-mono.  Repeat steps 3 and 4 for it, but using godot-demo-projects/mono/dodge_the_creeps/project.godot instead.
6) Build and run pixelorama, confirming that it starts fine without library load errors.
7) Repeat this for lorien and oh-my-git.  The latter should have some music playing in the main menu, although it's somewhat faint.

From: "lihop" <lihop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Tue, 16 Aug 2022 13:24:44 +0000
Message-ID: <177578.c1216634914@nixpkgs.nixlore.dev>
In-Reply-To: <177578@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#issuecomment-1216634914
X-GitHub-Login: lihop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Rotaerk, It's really great that you are working on this.

So far I have only found one problem. When running mono projects exported from the editor, they crash immediately and the following errors are printed to console:
```console
ERROR: The assembly 'GodotSharp' is out of sync.
   at: _load_api_assemblies (modules/mono/mono_gd/gd_mono.cpp:956)
ERROR: FATAL: Method failed.
   at: _load_api_assemblies (modules/mono/mono_gd/gd_mono.cpp:967)
```
The same error occurs on macOS and Windows when running exports for their respective platforms.

Some notes:
- For testing, I have been using the [Dodge the Creeps with C#](https://github.com/godotengine/godot-demo-projects/tree/aeb2d7b8d54887f82dafb22b9f136c29ebe0a104/mono/dodge_the_creeps) demo, but the same error occurs with exports of other mono projects.
- On NixOS, I use the `steam-run` package to run exported projects (e.g. `steam-run ./DodgeTheCreeps.x86_64`).
- I get the error with both v3.5.stable.mono and (by excluding a9c7462) v3.4.4.stable.mono.
- I am using the official export templates which the editor prompts to download:
  - [Godot_v3.5-stable_mono_export_templates.tpz](https://github.com/godotengine/godot/releases/download/3.5-stable/Godot_v3.5-stable_mono_export_templates.tpz)
  - [Godot_v3.4.4-stable_mono_export_templates.tpz](https://github.com/godotengine/godot/releases/download/3.4.4-stable/Godot_v3.4.4-stable_mono_export_templates.tpz)
- Exports of the project made using the official v3.4.4.stable.mono build (installed using [this buildFHSUserEnv overlay](https://gist.github.com/lihop/9518ea26a6d997697f7d6a8826d964d5) — derived from [this overlay](https://github.com/NixOS/nixpkgs/issues/42160#issuecomment-853050881)) work as expected.

Thanks for everything you have done thus far. I'm really looking forwards to this PR being merged as the buildFHSUserEnv overlay workaround isn't ideal and has caused me some other problems.

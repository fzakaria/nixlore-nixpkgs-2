From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steam: fix proton versions with pressure-vessel
Date: Mon, 01 Mar 2021 19:48:03 +0000
Message-ID: <114024.c788222168@nixpkgs.nixlore.dev>
In-Reply-To: <114024@nixpkgs.nixlore.dev>
References: <114024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114024#issuecomment-788222168
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `print_dir_tree("/overrides")`

You don't need this. If you do a **Help -> System Information** in Steam itself, it will produce JSON reports describing:

* the state of the system in the `LD_LIBRARY_PATH` Steam Runtime (used for native Linux games by default)
* the state of the system in the scout container runtime (used for native Linux games on an opt-in basis) if installed
* the state of the system in the soldier container runtime (used for Proton 5.13+, and maybe future native Linux games) if installed

For the container runtimes, these include a listing of what's in `/overrides`.

The reports are primarily intended for Valve bug reporting, but they should be equally useful for distros. They're produced by the `steam-runtime-system-info` tool, which is part of the same project as pressure-vessel.

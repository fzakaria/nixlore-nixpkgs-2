From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium 111+ builds crashy under sway with output scale != 1
Date: Sat, 08 Apr 2023 19:20:34 +0000
Message-ID: <225277.c1500960179@nixpkgs.nixlore.dev>
In-Reply-To: <225277@nixpkgs.nixlore.dev>
References: <225277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225277#issuecomment-1500960179
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> M112?

`112.0.5615.49 (Official Build) (64-bit)` from 0e19daa is still affected. Unrelated but what's the story with `chrome://version/` saying (`Official Build)`?

Test command: `nix run nixpkgs/nixos-unstable#chromium -- --user-data-dir=$(mktemp -d)`

Forgot to post the log here (it's in the upstream issue tho):

```
[139105:139105:0404/203928.426871:ERROR:wayland_event_watcher.cc(38)] libwayland: xdg_wm_base@15: error 4: wrong configure serial: 69136
[0404/203928.475957:ERROR:elf_dynamic_array_reader.h(64)] tag not found
[0404/203928.477108:ERROR:process_memory_range.cc(75)] read out of range
fish: Job 1, 'chromium --user-data-dir=(mktem…' terminated by signal SIGTRAP (Trace or breakpoint trap)
```

@yashlala does your log look like that? I don't see those call sites in your backtrace, although I'm not great at reading them.

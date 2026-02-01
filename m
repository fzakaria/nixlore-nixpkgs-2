From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Excessively long environment variables in kde plasma
Date: Sun, 01 Feb 2026 04:01:40 +0000
Message-ID: <126590.c3830324657@nixpkgs.nixlore.dev>
In-Reply-To: <126590@nixpkgs.nixlore.dev>
References: <126590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126590#issuecomment-3830324657
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's not supposed to improve performance (though it will, somewhat); it is supposed to avoid excessively long environment variables.

It improves performance by reducing amount of paths to search. I did a strace and found a significant amount of time is spent on performing IO. I did a strace on kate launching and found that 30k file-related system calls are needed before opening the actual file.

Clearing `XDG_DATA_DIRS= QML2_IMPORT_PATH= NIXPKGS_QT6_QML_IMPORT_PATH= QT_PLUGIN_PATH=` reduces the number of file-related syscalls to 18k, reducing time taken to 3.0 seconds. This nearly cuts file-related syscalls by a half.

There's still a lot of file scanning after this (as the wrapper still add lots of paths). Another issue I see is that each KDE app wrapper adds its own path. So say, if you launch konsole which launches konsole, then you get double amount of search paths added (similarly, you get more paths by having Dolphin launching Kate). I think a proper solution would require more fundamental rework by not relying on wrappers at all, however that might be tricky to implement.

PS. I started looking into this issue as I found that it's slower to launch kate on my host Linux than launching notepad in Windows in a VM, which is quite telling...

EDIT: I wonder if https://github.com/NixOS/nixpkgs/pull/44047 should be the correct way to handle these variables after all, rather than wrapping the programs..

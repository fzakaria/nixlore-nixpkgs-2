From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape crashes when I save or open a file
Date: Wed, 16 Aug 2023 21:12:42 +0000
Message-ID: <249616.c1681278008@nixpkgs.nixlore.dev>
In-Reply-To: <249616@nixpkgs.nixlore.dev>
References: <249616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249616#issuecomment-1681278008
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting. It sounds like it might be a GTK bug.

Are there any assertions or other messages in the systemd journal?

Could you provide the output of `coredumpctl gdb` after entering `bt` command there. Preferably with GTK debug symbols (add `gtk3` to `environment.systemPackages` and `environment.enableDebugInfo = true;`. You might need to re-log in (or run the `coredumpctl` command with `NIX_DEBUG_INFO_DIRS=/run/current-system/sw/lib/debug` in the environment) if you have not enabled it before.

From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome: let nautilus show audio/video properties
Date: Fri, 02 Dec 2022 11:18:11 +0000
Message-ID: <198617.c1335097288@nixpkgs.nixlore.dev>
In-Reply-To: <198617@nixpkgs.nixlore.dev>
References: <198617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198617#issuecomment-1335097288
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, it seems that when using `environment.sessionVariables.GST_PLUGIN_SYSTEM_PATH_1_0 = [...]`, and using the pulseaudio systemd user serivce, the `pulseaudio` wrapper *doesn't prefix `GST_PLUGIN_SYSTEM_PATH_1_0`* with its required deps[1]. (How/what/why?!)

If I start pulseaudio manually as my user, inheriting the same global env vars, then it works -- `GST_PLUGIN_SYSTEM_PATH_1_0` gets prefixed correctly.

[1] Inspected env var from running process: `gdb -q -ex "attach $(pidof pulseaudio)" -ex 'printf "%s\n", getenv("GST_PLUGIN_SYSTEM_PATH_1_0")' -ex "exit" | tr : \\n`

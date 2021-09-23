From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setting `dev.i915.perf_stream_paranoid` via `boot.kernel.sysctl` doesn't persist reboots
Date: Thu, 23 Sep 2021 18:59:27 +0000
Message-ID: <139182.c926074036@nixpkgs.nixlore.dev>
In-Reply-To: <139182@nixpkgs.nixlore.dev>
References: <139182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139182#issuecomment-926074036
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does doing `sudo sysctl -w dev.i915.perf_stream_paranoid=0` manually work

Yeah, it does

> `repeat 10000 { cat /proc/sys/dev/i915/ }` run this in zsh and rebuild and then check the output to check if the file disappears at some point
>
> sadly inotifywait does not work on /proc files therefore we cant use this command
> `$(nix-build '<nixos>' -A inotify-tools)/bin/inotifywait -m /proc/sys/vm/swappiness`

I tried the `repeat` command a few times but didn't see any errors

> looks like this is a issue on other distros too
> https://forum.manjaro.org/t/cant-change-dev-i915-perf-stream-paranoid-to-0/66339
>
> the command run by the systemd service can be run manually by doing
> `$(nix-build '<nixos>' -A systemd)/lib/systemd/systemd-sysctl`

Oh that's unfortunate. That command does work, though I have to run it as root. It appears to run without root but won't actually affect anything.

> if this is an upstream issue and can't be fixed on our side then at least this should work
>
> ```nix
> networking.localCommands = ''
>   ${pkgs.procps}/bin/sysctl -w dev.i915.perf_stream_paranoid=0
> '';
> ```
This does indeed work. Thank you!

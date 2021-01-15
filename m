From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam-run: can't use MIT shared memory
Date: Fri, 15 Jan 2021 20:10:08 +0000
Message-ID: <104412.c761172750@nixpkgs.nixlore.dev>
In-Reply-To: <104412@nixpkgs.nixlore.dev>
References: <104412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104412#issuecomment-761172750
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for taking care of that. But I guess I made something stupid, nixpkgs-review compiles `steam` but not `steam-run`:

```
$ nixpkgs-review pr 109466 --package steam-run
[...]
The following packages specified with `-p` are not rebuild by the pull request
steam-run
```
And if I just run `nixpkgs-review pr 109466` it's the same, it compiles steam, but then the `steam-run` executable is the one from the host:
```
$ nixpkgs-review pr 109466
[...]
3 packages built:
kodiPlugins.steam-launcher lutris steam

me@me$ nix-shell /home/leo/.cache/nixpkgs-review/pr-109466-2/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-109466-2]$ which steam-run 
/home/leo/.nix-profile/bin/steam-run

[nix-shell:~/.cache/nixpkgs-review/pr-109466-2]$ which steam
/nix/store/gh75yn9mamdp4368ydpm44w8zxg8fbm4-steam/bin/steam
```
And if I try to run this steam then it fails... Is it a bug of nixpkgs-review or am I missing something? I will also try to directly compile without using nixpkgs-review and see if it changes something.

From: "ramesh45345" <ramesh45345@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-fhs and vscodium-fhs crash on execution for non-NixOS
Date: Wed, 13 Apr 2022 21:12:16 +0000
Message-ID: <168431.c1098491772@nixpkgs.nixlore.dev>
In-Reply-To: <168431@nixpkgs.nixlore.dev>
References: <168431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168431#issuecomment-1098491772
X-GitHub-Login: ramesh45345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@berbiche Thanks for the tip. I admit I had wondered if GL drivers were a culprit when I experienced this issue on a machine with the nvidia driver. Unfortunately the `--disable-gpu` flag doesn't seem to change much. Here is the output for vscodium-fhs.

```
$ nix-shell -p vscodium-fhs --command "codium --verbose --log trace --disable-gpu --version"
1.65.2
c722ca6c7eed3d7987c0d5c3df5c45f6b15e77d1
x64
$ nix-shell -p vscodium-fhs --command "codium --verbose --log trace --disable-gpu"
Gtk-Message: 15:26:03.745: Failed to load module "colorreload-gtk-module"
```
Same sort of output, no real change (program doesn't load). I also tried using nixGL (a non-NixOS wrapper for GL drivers) in a previous attempt, to no avail. I may later on try some of the workarounds mentioned in the linked report, but I'm unsure if this actually is a GL issue, or some other issue, since I get GL errors with normal code and codium, and those will still launch inside a VM environment.

From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild overrides ssh ControlPath
Date: Mon, 11 Apr 2022 20:43:13 +0000
Message-ID: <168322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168322
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I wanted to run `nixos-rebuild switch --flake '.#runner' --target-host example.com`
I do this from a nix-shell which makes the control socket a tad long, deployment fails with:
```
unix_listener: path "/tmp/nix-shell.ALygQn/nixos-rebuild.Xf5hWG/ssh-example.com.I9XWzKh3xOHIhaDg" too long for Unix domain socket
```

If I exit the nix-shell it succeeds. I then spent several minutes trying to understand why  `export NIX_SSHOPTS="-xvvvv -F ssh_config "` (with ssh_config overriding the ssh ControlPath ) was ignoring my ControlPath change. Directly setting the config would work though, i.e., ` export NIX_SSHOPTS="-vvvv -F ssh_config -o ControlPath=./%C"` works.

Turns out the option is overriden in https://github.com/NixOS/nixpkgs/blob/b1cdb609b053db6414e088fe0479c374203df841/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L421 . It looks used just in case of cleanup https://github.com/NixOS/nixpkgs/blob/b1cdb609b053db6414e088fe0479c374203df841/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L376

I wonder if changing the line to 
`SSHOPTS="${NIX_SSHOPTS:- -o ControlMaster=auto -o ControlPath=$tmpDir/ssh-%n -o ControlPersist=60}"`
wouldn't be better ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168322

From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs package map-2.1 fails to build, with a 404 error
Date: Fri, 12 Mar 2021 22:02:31 +0000
Message-ID: <116106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116106
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

Something in my emacs config apparently requires map.2.1.el, because when I try to rebuild my system, I get this error: 

```
builder for '/nix/store/c6d7iynp8a2mc7fjylvk7blj3apacz8c-map-2.1.el.drv' failed with exit code 1; last 7 log lines:
  
  trying https://elpa.gnu.org/packages/map-2.1.el
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 404 Not Found
  error: cannot download map-2.1.el from any mirror
error: --- InvalidPath ------------------------------------------------------------------------------------------ nix
path '/nix/store/40sfzgqqiwrdvn8fql6k5j6radqdfgmn-map-2.1.el' is not valid
```

I wish I knew more about this, like what package requires map-2.1. All I know is that it's something in my emacs config and/or Doom Emacs as per [nix-doom-emacs](https://github.com/vlaci/nix-doom-emacs). 

I also reported this [here on nix-doom-emacs](https://github.com/vlaci/nix-doom-emacs/issues/173).

**To Reproduce**
Steps to reproduce the behavior:
1. Try to install the emacs package above, via nixpkgs. With nixpkgs on master, run `nix-build -A emacsPackages.map`. 
2. Notice that it doesn't work, giving the errors above. 

**Expected behavior**

I expect my system to build. 

**Additional context**
[Here are all my relevant nix configuration files.](https://github.com/JonathanReeve/dotfiles/tree/master/dotfiles)


**Metadata**

```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.2, NixOS, 21.05.20210309.29b0d4d (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116106

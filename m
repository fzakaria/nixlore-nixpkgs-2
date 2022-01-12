From: "neighborhood999" <neighborhood999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Setting p10k theme for zsh not works
Date: Wed, 12 Jan 2022 02:05:39 +0000
Message-ID: <154696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154696
X-GitHub-Login: neighborhood999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Hi, I'm rookie of the nix and start using nix recently for my computer setup, but encounter a problem and didn't understand what's going on.

I enable `zsh` and want to apply p10k theme on my terminal, after setup I want to adjust `POWERLEVEL9K_LEFT_PROMPT_ELEMENTS` and cannot work.

### Steps To Reproduce

First, I setup plugins in `zsh`

```nix
{
  plugins = [
          {
            name = "powerlevel10k";
            src = pkgs.zsh-powerlevel10k;
            file = "share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
          }
          {
            name = "powerlevel10k-config";
            src = lib.cleanSource ./p10k-config;
            file = "p10k.zsh";
          }
  ];
}
```

after research I added this:

```diff
{
  zsh  = {
+    localVariables = {
+     POWERLEVEL9K_CONTEXT_TEMPLATE="😎";
+     POWERLEVEL9K_LEFT_PROMPT_ELEMENTS=["context" "dir" "dir_writable"];
+    };
  };
}
```

### Expected behavior

I expected the `context` will display the emoji that I set, but didn't change.

### Additional context

I checked the `.zshrc` in my home and found have these two variables existing in my configuration:

```diff
typeset -U path cdpath fpath manpath



for profile in ${(z)NIX_PROFILES}; do
  fpath+=($profile/share/zsh/site-functions $profile/share/zsh/$ZSH_VERSION/functions $profile/share/zsh/vendor-completions)
done

HELPDIR="/nix/store/45b40n40xshb3s6ds85a7gdfvj26905h-zsh-5.8/share/zsh/$ZSH_VERSION/help"

+ POWERLEVEL9K_CONTEXT_TEMPLATE="😎"
+ POWERLEVEL9K_LEFT_PROMPT_ELEMENTS=("context" "dir" "dir_writable")


path+="$HOME/.zsh/plugins/powerlevel10k"
fpath+="$HOME/.zsh/plugins/powerlevel10k"
path+="$HOME/.zsh/plugins/powerlevel10k-config"
fpath+="$HOME/.zsh/plugins/powerlevel10k-config"
path+="$HOME/.zsh/plugins/fast-syntax-highlighting"
fpath+="$HOME/.zsh/plugins/fast-syntax-highlighting"


# Oh-My-Zsh/Prezto calls compinit during initialization,
# calling it twice causes slight start up slowdown
# as all $fpath entries will be traversed again.
autoload -U compinit && compinit

source /nix/store/ahwwabhs5aw381fiszdsqmk0i4l9mvim-zsh-autosuggestions-0.7.0/share/zsh-autosuggestions/zsh-autosuggestions.zsh



# Environment variables
. "/Users/jiepeng/.nix-profile/etc/profile.d/hm-session-vars.sh"

if [[ -f "$HOME/.zsh/plugins/powerlevel10k/share/zsh-powerlevel10k/powerlevel10k.zsh-theme" ]]; then
  source "$HOME/.zsh/plugins/powerlevel10k/share/zsh-powerlevel10k/powerlevel10k.zsh-theme"
fi
if [[ -f "$HOME/.zsh/plugins/powerlevel10k-config/p10k.zsh" ]]; then
  source "$HOME/.zsh/plugins/powerlevel10k-config/p10k.zsh"
fi
if [[ -f "$HOME/.zsh/plugins/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh" ]]; then
  source "$HOME/.zsh/plugins/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh"
fi

...
```


### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.2.0, macOS 12.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.5.1`
 - channels(jiepeng): `"home-manager"`
 - channels(root): `"nixpkgs-22.05pre344305.32356ce11b8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```


Thank You!!!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154696

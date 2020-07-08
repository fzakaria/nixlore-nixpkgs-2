From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish and motd options conflicting
Date: Wed, 08 Jul 2020 06:48:37 +0000
Message-ID: <92639.c655323604@nixpkgs.nixlore.dev>
In-Reply-To: <92639@nixpkgs.nixlore.dev>
References: <92639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92639#issuecomment-655323604
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I have checked and here are the results.

 
```
  users.defaultUserShell = pkgs.bash;
```

`bash` and login with `su` = nothing appears
`bash` and login via `ssh` = motd appears
`bash` and login in tty = motd appears
`bash` and login via UI (gnome) = motd appears under the username box

```
  programs.fish.enable = true;
  users.defaultUserShell = pkgs.fish;
```

`fish` and login with `su` = only fish welcome message appears
`fish` and login with `ssh`= motd + fish welcome message appears
`fish` and login with tty = motd + fish welcome message appears
`fish` and login via UI (gnome) = motd appears under the username box


```
  programs.zsh.enable = true;
  users.defaultUserShell = pkgs.zsh;
```

`zsh` and login with `su` = nothing appears
`zsh` and login with `ssh` = motd appears
`zsh` and login in tty = motd appears
`zsh` and login via UI (gnome) = motd appears under the username box


Conclusion:
The motd message does not appear at all when logging in with the `su` command

Edit:
After reading https://www.unix.com/unix-for-dummies-questions-and-answers/216885-why-doesnt-motd-show-up-when-i-su-root.html & https://community.hpe.com/t5/system-administration/disable-motd-for-quot-su-quot-commands/td-p/4350791

I guess that is for the better not to have motd when switching users with `su`. So hereby I close this issue as it asks for some behaviour not to be desired.

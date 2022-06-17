From: "alpha-bit" <alpha-bit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: startx display manager does not support autoLogin.
Date: Fri, 17 Jun 2022 11:54:24 +0000
Message-ID: <177924.c1158797161@nixpkgs.nixlore.dev>
In-Reply-To: <177924@nixpkgs.nixlore.dev>
References: <177924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177924#issuecomment-1158797161
X-GitHub-Login: alpha-bit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so it should not be classified as such, if i just want the startx command i would just install the package... right?...

and that would be ok if there is a way to login on tty1 only, where i can detect if i'm at tty and is so call startx.

O.o ... but this has been talked about, have you read https://github.com/NixOS/nixos-search/issues/492?...

if startx.enable is being classified as desktopManager, then should also support autologin and autorun. And run in a restarting loop, startx could be renamed to startx-loop with a startx-loop.xinitrc and a startx-loop.between=' a sh that runs between restarts and let's me less the x output'.

And if i wish just to have startx at console, i'll just add it to the list of packages.

So, how can i autologin at tty1 only?...
or how can i just run my-startx under my user after booting?...
or will startx get fixed as a pseudo desktopManager?...

i just want to autologin ::: it's sad and hurts to have lightdm installed just for that... :( ... i also don't need neither want lightdm asking me for user/pass when i exit the window manager...

Below is what i now use in the debian i'm migrating from.

```
# To be used at ~/.bash_login,
# typically like:
#
#   eval "`$ABS/bash/maybe_startx x`"

readonly ABS_started_x='$1' ;
export ABS_started_x ;

## maybe start X

printf "\nStart X... y ?  " ;

read -n1 -t \
  ${ABS_X_timeout_to_startx:-1} a ||
    a=y ;  # timed out
echo ;

[ -z "$a" -o "$a" = y ] &&
{
  xoutput=`startx 2>&1` ;

  ## X exited, maybe exit shell?

  printf "\nExit shell... y  ?  " ;

  read -n1 -t \
    ${ABS_X_timeout_to_shell:-3} a ||
      a=y ;  # timed out
  echo ;

  [ -z "$a" -o "$a" = y ] && exit ;

  ## Enter shell, maybe view startx output?

  printf "\nView startx output... y  ?  " ;

  read -n1 a ; echo ;

  [ -z "$a" -o "$a" = y ] &&

    printf %s "$xoutput" | less ;

} ;

trap - 2 20 ;  # Enable CTRL+C/Z
```

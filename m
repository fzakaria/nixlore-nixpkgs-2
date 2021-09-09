From: "doyougnu" <doyougnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: J addons
Date: Thu, 09 Sep 2021 03:39:58 +0000
Message-ID: <97940.c915736567@nixpkgs.nixlore.dev>
In-Reply-To: <97940@nixpkgs.nixlore.dev>
References: <97940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97940#issuecomment-915736567
X-GitHub-Login: doyougnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For any future `j` beginner on nixos, here's the workaround:

1. create a `startup.ijs` file in the path returned by running `jpath '~config'` in the `j` interpreter, for example mine is: `/home/doyougnu/j64-901-user/config/startup.ijs`
2. In `startup.ijs` add `SystemFolders_j_ =: ('addons' ; '/home/<user-name>/j64-901-user/addons') , SystemFolders_j_` as mentioned by @jfaure above. For example:
```j
NB. startup.ijs
SystemFolders_j_ =: ('addons' ; '/home/doyougnu/j64-901-user/addons') , SystemFolders_j_
... NB. rest of your definitions
```
3. make sure that `home/<user-name>/j64-901-user/addons` exists
4. Now to manually add a library you must git clone it. For example to add `math/misc` do the following:
  1. `cd /home/<user-name/j64-901-user/addons`
  2. `git clone  https://github.com/jsoftware/math_misc.git`
  3. The paths must match _exactly_ to what j expects, thus we need `math_misc` to be `math/misc` so
  4. In `/home/<user-name/j64-901-user/addons/` run `mkdir math`
  5. now `mv math_misc math/misc`
  6. So `math/misc` should contain all the `*.ijs` files like `trig.ijs`
5. Now in a script with any root directory you should be able to do `load 'trig'` and load an addon from user land

Sources: https://www.jsoftware.com/help/learning/26.htm
Note that the `startup.ijs` file is referenced and loaded for all `j interpreter` sessions created by the user whose home directory contains `j64-901-user/addons/startup.ijs` (at least I'm pretty sure this is the case)

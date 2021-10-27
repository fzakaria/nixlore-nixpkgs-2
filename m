From: "datMaffin" <datMaffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client "Launch on System Startup" links by using a absolute path to the nextcloud-client executable
Date: Wed, 27 Oct 2021 20:17:30 +0000
Message-ID: <141816.c953276879@nixpkgs.nixlore.dev>
In-Reply-To: <141816@nixpkgs.nixlore.dev>
References: <141816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141816#issuecomment-953276879
X-GitHub-Login: datMaffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @kranzes,

I am pinging you, as I just stumbled upon the fact that you recently added yourself as a maintainer of the nextcloud-client package.


I was working on a patch to fix the generation of the autostart entry (this issue).

I tested my changes based on nixos 21.05 (also had manually updated to the 3.3.5 version): See https://github.com/datMaffin/nixpkgs/tree/local

However, I then began to create a PR to the upstream nixpkgs. However, I noticed that the current 3.3.5 nextcloud-client seems to crash on startup (even without my patches):

* When started in fish
  ```
  nextcloud --background
  fish: Job 1, 'nextcloud --background' terminated by signal SIGSEGV (Address boundary error)
  ```

* When started in bash (I don't know why the result is different. I guess that fish just prints out a more detailed error message):
  ```
  nextcloud --background
  Segmentation fault (core dumped)
  ```


While the upstream nextcloud-client and my 21.05 based nextcloud-client v3.3.5 use different hashes ( I am kind of curious how this works... :wink: ):

* You entered the hash `"sha256-kqNN9P0G/Obi/8PStmLxImQdqkhLnJoFZ7dLpqe11TI="`
* I have the hash `"sha256:0cnmnnkscjxpcw2rm72b92m1sr12y5ibdln3zzifdz06zps4v8wj"`
  - I got the hash by purposfully entering a wrong hash, then building (which will result in an error that will show what would have been a correct hash).

it crashes for me with both hashes. 
I am therefore assuming that either some dependency broke, or that there is some issue related to the fact that I am based on 21.05 and am not on unstable.

I always installed nextcloud-client via `nix-env -f ~/Documents/nixpkgs/ -iA nextcloud-client` with `nixpkgs` on a current master.

---

* Does the current nextcloud-client version work for you (@Kranzes) ?
* Any comment on this issue/PR? (If your nextcloud-client works, could you try the PR? Would like to reopen the PR #143215.)

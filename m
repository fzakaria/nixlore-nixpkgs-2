From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qt/KDE applications segfault on start due to stale qmlcache
Date: Wed, 15 Jun 2022 06:35:39 +0000
Message-ID: <177720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177720
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

We've had a recurring problem since 2017 that manifests itself with Qt based applications (and therefore a lot of KDE) that fail to launch as they segfault on start due to a stale `qmlcache` directory.

Some examples:
- https://github.com/NixOS/nixpkgs/issues/32072
- https://github.com/NixOS/nixpkgs/issues/32577
- https://github.com/NixOS/nixpkgs/issues/35013
- https://github.com/NixOS/nixpkgs/issues/125545
- https://github.com/NixOS/nixpkgs/issues/152284
- https://github.com/NixOS/nixpkgs/issues/174019
  
Apart from being an annoyance whenever individual components are affected by this, when *critical* components (such as parts of the plasma desktop) face this, people are left with environments they cannot get into.

Additionally, there are 2 types of affected programs that most likely will require different solutions:
a. those that run at a system level (such as sddm)
b. user level applications
   
The purpose of this ticket is to see if we can come up with a proper solution once and for all.

The following is a workaround for the current user only:

```sh
# substitute -delete for -print if you want to see what happens instead of actually deleting the files
find ${XDG_CACHE_HOME:-$HOME/.cache}/**/qmlcache -type f -delete
```

Any comments?

Cc: @NixOS/qt-kde 

### Possible solutions

#### System level applications

So far I only know of `sddm` and it was fixed by using `tmpfiles` to clear out the directory on boot. I propose dealing with other system level applications (if any) the same way as they should have a known `$HOME` and we should know up front which applications require the workaround.

#### User level applications

##### an activation script 

The script runs as root and finds all `qmlcache` directories under `/home` and empties them.

Pros:
 - very easy to do and reason about
 - covers almost all cases
 
Cons:
 - doesn't work for users with encrypted home that are not logged in
 - it's heavy-handed in the sense that it deletes data far more often than technically necessary
 - suddenly having directories yanked out from underneath may cause applications to crash
 - if home-manager is in use and *not* included as a NixOS module, we would need cooperation from home-manager in order to run the same script on activation of a new home-manager generation but this would only handle the current user unless the user can `sudo/doas`.

   
##### script run on a timer

Runs the activation script but scheduled instead.

Pros:
 - can't really think of any
   
Cons:
 - same as above but with the added complexity of the user(s) not knowing when it happens


##### systemd user unit runs script on login

Runs the activation script but on login through a systemd user oneshot service

Pros:
 - handles encrypted home
 - handles all users incl those that are not logged in when a new generation is activated

Cons:
 - doesn't handle the case where a new generation is activated without the user logging out and back in
 - it's heavy-handed in the sense that it deletes data far more often than technically necessary

   
##### hybrid activation/login

Have both the activation scripts (NixOS/home-manager) and a systemd user unit execute the same clean-up script.

Pros:
 - covers pretty much all scenarios
   
Cons:
 - it's heavy-handed in the sense that it deletes data far more often than technically necessary
 - suddenly having directories yanked out from underneath may cause applications to crash
   
### Not viable

- tmpfiles on its own as we cannot glob and clean out directories
- wrap every application potentially affected by this with a script that clears out the relevant directory. It's a maintenance nightmare and re-active.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177720

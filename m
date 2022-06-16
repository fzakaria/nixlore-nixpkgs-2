From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Updating Pharo to the latest version
Date: Thu, 16 Jun 2022 22:08:44 +0000
Message-ID: <97138.c1158181122@nixpkgs.nixlore.dev>
In-Reply-To: <97138@nixpkgs.nixlore.dev>
References: <97138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97138#issuecomment-1158181122
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Silly question: how does one run pharo on `x86_64-linux`? I wondered if we could drop `gcc48` from `nixpkgs` (`pharo` is the last user). And tried to transition pharo from `gcc48` to something newer until update is ready. But I'm struggling to check if current state works today:
```
$ nix run nixpkgs#pharo-launcher
using VM selected by image type.
  image: /nix/store/l3n508mqg5ma22z38ijwvqbzfa8j1fb3-pharo-launcher-2017.02.28/share/pharo-launcher/pharo-launcher.image
  type:  Smalltalk image Spur 32b +C+NF (6521)
  vm:    /nix/store/2qvb6pslh0rkglmhmv5kxjq6pqrq4jlj-pharo-spur32/bin/pharo-spur
pthread_setschedparam failed: Operation not permitted
This VM uses a separate heartbeat thread to update its internal clock
and handle events.  For best operation, this thread should run at a
higher priority, however the VM was unable to change the priority.  The
effect is that heavily loaded systems may experience some latency
issues.  If this occurs, please create the appropriate configuration
file in /etc/security/limits.d/ as shown below:

cat <<END | sudo tee /etc/security/limits.d/pharo.conf
*      hard    rtprio  2
*      soft    rtprio  2
END

and report to the pharo mailing list whether this improves behaviour.

You will need to log out and log back in for the limits to take effect.
For more information please see
https://github.com/OpenSmalltalk/opensmalltalk-vm/releases/tag/r3732#linux
```
There is a window flash for a second and nothing else. Should it normally work as is?

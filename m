From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tup: fusermount not setuid when using nix-shell --pure
Date: Thu, 24 Dec 2020 03:22:03 +0000
Message-ID: <107516.c750721539@nixpkgs.nixlore.dev>
In-Reply-To: <107516@nixpkgs.nixlore.dev>
References: <107516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107516#issuecomment-750721539
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this works but like I mentioned I don't know the implications:

```
    tup = pkgs.tup.overrideAttrs (oldAttrs: rec {
      patchPhase = ''
        substituteInPlace src/tup/server/fuse_server.c \
          --replace "system(\"fusermount" "system(\"/run/wrappers/bin/fusermount";
      '';
    });
```

```
default 127 tmp > nix-shell --pure -p fuse -p tup -p utillinux --run "whereis tup"
tup: /nix/store/6p6ik03j78rym178055mvnf0wf9nimqg-tup-0.7.9/bin/tup
default 000 tmp > strings /nix/store/6p6ik03j78rym178055mvnf0wf9nimqg-tup-0.7.9/bin/tup | grep fusermount
 /run/wrappers/bin/fusermount -u -z .tup/mnt
 ```

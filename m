From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: update patches
Date: Thu, 18 Nov 2021 15:57:01 +0000
Message-ID: <146463.c972998908@nixpkgs.nixlore.dev>
In-Reply-To: <146463@nixpkgs.nixlore.dev>
References: <146463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146463#issuecomment-972998908
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat, my motivation for [009](https://ftp.gnu.org/gnu/bash/bash-5.1-patches/bash51-009) was to be able to use `DynamicUser=` in some NixOS services without workaround as this one for `syncoid`:
```
BindReadOnlyPaths = [ builtins.storeDir "/etc" "/run" "/bin/sh"
  # A custom LD_LIBRARY_PATH is needed to access in `getent passwd`
  # the systemd's entry about the DynamicUser=,
  # so that ssh won't fail with: "No user exists for uid $UID".
  #
  # Unfortunately, Bash 5.1 is incompatible with libnss_systemd.so:
  # https://www.mail-archive.com/bug-bash@gnu.org/msg24306.html
  # Hence we cannot just directly put this custom LD_LIBRARY_PATH
  # in the service's environment as one would expect
  # but have to use a workaround: wrapping ssh.
  # This wrapping is done here as a mounted path because
  # because Nixpkgs' wrapping of syncoid enforces the use
  # of the ${pkgs.openssh}/bin/ssh path.
  # This problem does not arise on NixOS systems where stdenv.hostPlatform.libc == "musl",
  # because then Bash is built with --without-bash-malloc
  # This problem will be fixed once https://ftp.gnu.org/gnu/bash/bash-5.1-patches/bash51-009
  # has been applied to Bash.
  ("${pkgs.writeShellScript "ssh-with-support-for-DynamicUser" ''
    export LD_LIBRARY_PATH="${config.system.nssModules.path}"
    exec -a ${pkgs.openssh}/bin/ssh /bin/ssh "$@"
  ''}:${pkgs.openssh}/bin/ssh")

  "${pkgs.openssh}/bin/ssh:/bin/ssh"
];
```
So at least there is a workaround in this case, but knowing that this bug allows to "overwrite memory bounds checking" it sounds like it may be exploitable, though I don't have any proof of concept to back that up. Therefore I would prefer to have those patches included as soon as possible. To this end I'm rebasing against `staging-next` as you suggested.

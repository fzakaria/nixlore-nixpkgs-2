From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 09 Mar 2023 15:16:56 +0000
Message-ID: <216245.c1462232093@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1462232093
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest changes allow me to auth with this config

```
  services.howdy.enable = true;
  services.howdy.settings = {
    video = {
      frame_width = 640;
      frame_height = 320;
    };
  };
  services.linux-enable-ir-emitter.enable = true;
```

I do get this error on subsequent switches:

```
/etc/linux-enable-ir-emitter directory contains user files. Symlinking may fail. at /nix/store/rg5rf512szdxmnj9qal3wfdnpfsx38qi-setup-etc.pl line 109.
could not create symlink /etc/linux-enable-ir-emitter at /nix/store/rg5rf512szdxmnj9qal3wfdnpfsx38qi-setup-etc.pl line 133.
```

And failure to detect a face is a fatal error, where I'd expect it to fall through to the next pam module. This may or may not be an upstream error:

```
terminate called after throwing an instance of 'std::system_error'
  what():  Invalid argument
```

Unlike fprintd, howdy authentication is used when I connect to the host over SSH and try to sudo. Also not sure if this is an upstream issue, or our setup.

From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: abricotine
Date: Wed, 01 Dec 2021 14:46:52 +0000
Message-ID: <148152.c983712703@nixpkgs.nixlore.dev>
In-Reply-To: <148152@nixpkgs.nixlore.dev>
References: <148152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148152#issuecomment-983712703
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a set of issues with this application, unfortunately:

- Uses a very old Electron version (6). Currently we are on 16. That's not a major issue though.
- Now, it does not create the .config directory with the correct permissions, so I get a bunch of permission errors:

```
[
  [Error: EACCES: permission denied, mkdir '/home/bjorn/.config/Abricotine/app/dict/da_DK'] {
    errno: -13,
    code: 'EACCES',
    syscall: 'mkdir',
    path: '/home/bjorn/.config/Abricotine/app/dict/da_DK'
  },
  [Error: EACCES: permission denied, mkdir '/home/bjorn/.config/Abricotine/app/dict/de_DE'] {
    errno: -13,
    code: 'EACCES',
    syscall: 'mkdir',
    path: '/home/bjorn/.config/Abricotine/app/dict/de_DE'
  },
  [Error: EACCES: permission denied, mkdir '/home/bjorn/.config/Abricotine/app/dict/en_US'] {
    errno: -13,
    code: 'EACCES',
    syscall: 'mkdir',
    path: '/home/bjorn/.config/Abricotine/app/dict/en_US'
  },
  [Error: EACCES: permission denied, mkdir '/home/bjorn/.config/Abricotine/app/dict/es'] {
    errno: -13,
    code: 'EACCES',
    syscall: 'mkdir',
    path: '/home/bjorn/.config/Abricotine/app/dict/es'
  },
... (There is more)
```

And with that, you get the error
```
·> ./result/bin/abricotine
Error while loading localization data: Error: ENOENT: no such file or directory, open '/home/bjorn/.config/Abricotine/app/lang/en.json'
```

I can try to replicate the directories at the beginning, but who knows if that would work, plus it would make the process more cumbersome.

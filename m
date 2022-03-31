From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3: don't patch out -Wl,-stack_size,1000000"
Date: Thu, 31 Mar 2022 18:19:35 +0000
Message-ID: <166516.c1084949227@nixpkgs.nixlore.dev>
In-Reply-To: <166516@nixpkgs.nixlore.dev>
References: <166516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166516#issuecomment-1084949227
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version packaged with macOS:
```console
❯ /usr/bin/python3 -c "import sysconfig; print(sysconfig.get_config_var('LINKFORSHARED'))"
-Wl,-stack_size,1000000  -framework CoreFoundation Python3.framework/Versions/3.8/Python3
```

Version installed by Homebrew:
```console
❯ /opt/homebrew/bin/python3 -c "import sysconfig; print(sysconfig.get_config_var('LINKFORSHARED'))"
-Wl,-stack_size,1000000  -framework CoreFoundation /opt/homebrew/opt/python@3.9/Frameworks/Python.framework/Versions/3.9/Python
```

I was surprised by the latter since, I remember the maintainer of `kitty` saying folks should use Homebrew's Python to build `kitty` to get around the `-stack_size` issue.

I'll investigate a little more.

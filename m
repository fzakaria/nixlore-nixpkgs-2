From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glib: Add support for GNOME Console
Date: Mon, 28 Mar 2022 02:51:26 +0000
Message-ID: <165975.c1080124826@nixpkgs.nixlore.dev>
In-Reply-To: <165975@nixpkgs.nixlore.dev>
References: <165975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165975#issuecomment-1080124826
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While at it, should we also add Pantheon Terminal

Personally, this sounds good to me. I think `-x` should be used when calling `io.elementary.terminal`.

---

I actually have a very wired question for gnome-console, if I have a `~/.local/share/applications/test.desktop` file as:

```
[Desktop Entry]
Type=Application
Version=1.0
Name=Test
GenericName=Test
Comment=Test
Icon=htop
Exec=/home/bobby285271/test.sh --randomarg
Terminal=true
Categories=System;ConsoleOnly;
Keywords=system
```

And a `/home/bobby285271/test.sh` executable file as:

```bash
#!/usr/bin/env bash
echo "hello"
if [[ "${1}" == "--randomarg" ]]
then
  echo "world"
fi
sleep 10
```

Can `kgx -e` handle the `--randomarg` arg correctly? I expect a terminal window pop up and say hello world.

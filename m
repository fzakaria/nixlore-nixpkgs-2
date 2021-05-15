From: "djahandarie" <djahandarie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cisco Webex Client for Linux
Date: Sat, 15 May 2021 18:15:15 +0000
Message-ID: <122744.c841703599@nixpkgs.nixlore.dev>
In-Reply-To: <122744@nixpkgs.nixlore.dev>
References: <122744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122744#issuecomment-841703599
X-GitHub-Login: djahandarie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: it seems like CiscoCollabHost forks and execs itself without the LD_LIBRARY_PATH environment variable. So the solution seems to be to use wrapProgram on CiscoCollabHost so it gets set again, as opposed to the makeWrapper method you were using.

```
    wrapProgram $out/opt/Webex/bin/CiscoCollabHost \
      --prefix LD_LIBRARY_PATH : $out/opt/Webex/lib

    ln -s $out/opt/Webex/bin/CiscoCollabHost $out/bin/webex
```
@Pacman99

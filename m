From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PulseAudio doesn't start because of malloc assertion failure after 21.11 update
Date: Fri, 25 Mar 2022 12:22:21 +0000
Message-ID: <165418.c1078977904@nixpkgs.nixlore.dev>
In-Reply-To: <165418@nixpkgs.nixlore.dev>
References: <165418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165418#issuecomment-1078977904
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking around, I saw two similar issues

- https://www.odi.ch/weblog/posting.php?posting=721. They used `strace` to determine that pulse was failing while opening a file under `$HOME/.pulse`. They removed that directory and it solved the issue
- https://together.jolla.com/question/144623/solved-no-more-sound-nor-microphone-pulseaudio-problem/. They removed everything under `$HOME/.config/pulse` to solve their issue

The issue is likely one of state being corrupted. Do you have a folder `$HOME/.config/pulse` containing what appears to be some state files? If so, try removing them (or temporarily renaming the directory. Idk what exactly it is that is stored there) and then rebooting

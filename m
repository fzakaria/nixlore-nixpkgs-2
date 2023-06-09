From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.streamLayeredImage produces wrong system paths
Date: Fri, 09 Jun 2023 18:05:48 +0000
Message-ID: <102962.c1584958779@nixpkgs.nixlore.dev>
In-Reply-To: <102962@nixpkgs.nixlore.dev>
References: <102962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102962#issuecomment-1584958779
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`contents` in `buildImage` is now deprecated in favor of `copyToRoot` which seems to be suffering from a similar issue. It sometimes copies files to `/bin`, etc. and sometimes copies symlinks. I stumbled upon this when I tried to convert my code to use `copyToRoot`. I need functioning `sudo` in the image, so I just set the suid bit on the `sudo` binary and added users to `/etc/sudoers` in `runAsRoot`. Now that approach sometimes works and sometimes doesn't based on the presence of other seemingly random packages in `copyToRoot`. Sometimes the binary is a symlink and sometimes `sudoers` is a symlink. I described it here https://discourse.nixos.org/t/using-copytoroot-to-add-sudo-to-images-created-by-dockertools.

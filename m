From: "matthewpi" <matthewpi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: _1password/_1password-gui ssh key support on NixOs (Gnome). 22.11
Date: Thu, 20 Apr 2023 18:29:56 +0000
Message-ID: <222991.c1516768642@nixpkgs.nixlore.dev>
In-Reply-To: <222991@nixpkgs.nixlore.dev>
References: <222991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222991#issuecomment-1516768642
X-GitHub-Login: matthewpi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For some reason `programs._1password` is not there, I tried to update both flake inputs and home.stateVersion to 2.11 but It does not work, I have absolutely no clue of what is going on smiling_face_with_tear

Keep in mind that nix-darwin uses completely separate modules from NixOS.  You can find the available options [here](https://daiderd.com/nix-darwin/manual/index.html#sec-options).

For macOS, you don't need the SUID wrapper or polkit policies.  So you should just be fine adding the `_1password` and `_1password-gui` packages manually without using `programs.` option.

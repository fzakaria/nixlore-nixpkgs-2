From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland by default now on KDE (??) + clock broken
Date: Tue, 02 Nov 2021 10:45:10 +0000
Message-ID: <143272.c957323052@nixpkgs.nixlore.dev>
In-Reply-To: <143272@nixpkgs.nixlore.dev>
References: <143272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143272#issuecomment-957323052
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current status:

- The clock issue can be workaround by setting `services.xserver.desktopManager.plasma5.runUsingSystemd = true` since #144098 which is already in `master`.
  It will be fixed (without `runUsingSystemd`) in #143842
- The default session will be set back to X11 on SDDM in #143673 
  Currently, you can manually switch to X11 and login once, and SDDM will remember your last choice (hopefully, it may be reset if you change available desktop sessions. It's an issue of SDDM and I'll look into it later).

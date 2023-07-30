From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't set multiple targets with Btrbk
Date: Sun, 30 Jul 2023 20:12:29 +0000
Message-ID: <241662.c1657256506@nixpkgs.nixlore.dev>
In-Reply-To: <241662@nixpkgs.nixlore.dev>
References: <241662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241662#issuecomment-1657256506
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your help. I must admit I'm a bit confused by the suboptions within subsections. Below is an example of what I'm trying to achieve. Simply. Notice in the target option, I'm trying to achieve 2 targets. I can't figure out how to achieve this with the current nesting scheme used.

    btrbk-d = {
      onCalendar = "hourly";
      settings = {
        snapshot_create       = "onchange";
        snapshot_preserve     = "24h 14d 12w *m";
        snapshot_preserve_min = "1h";
        target_preserve       = "24h 14d 12w *m";
        target_preserve_min   = "1h";
        subvolume    = "/mnt/btrbk-d/d";
        snapshot_dir = "/mnt/btrbk-d/snaps";
        target       = [ "/mnt/back1/snaps" "/mnt/back2/snaps" ];
      };
    };

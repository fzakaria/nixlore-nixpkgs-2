From: "TafkaMax" <TafkaMax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNS3 needs to setcap on ubridge
Date: Fri, 26 Apr 2024 11:57:50 +0000
Message-ID: <102536.c2079244897@nixpkgs.nixlore.dev>
In-Reply-To: <102536@nixpkgs.nixlore.dev>
References: <102536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102536#issuecomment-2079244897
X-GitHub-Login: TafkaMax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Quick FYI here (apparently I did subscribe to this issue at some point):
> 
>     1. What is really required for this issue is a proper NixOS module for `gns3-server` (I once had a local draft back when I played around with it but never got around to cleaning it up for Nixpkgs).
> 
>     2. `security.wrapper` is a NixOS option and only works inside a NixOS configuration (the new binary will then be located at `/run/wrappers/bin/ubridge`). There is no way to implement this in the `ubridge` package as Nix cannot allow this for security reasons.
> 
>     3. `gns3-server` reads a configuration file (https://docs.gns3.com/docs/using-gns3/administration/gns3-server-configuration-file/) that can refer to the correct binary (via `ubridge_path` in this case).

Trying to get this to work, but my gns3-server conf file is overwritten every time I try to launch the gns3-gui. Some options stay, but the ubridge_path is overwritten every time. :( 

Hoping for 24.05, as gns3 seems to be a module now.

EDIT:

In the end I needed `permissions = "u+rx,g+rx,o+rx";` for it to work for my user.

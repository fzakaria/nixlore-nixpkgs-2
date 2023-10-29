From: "adingbatponder" <adingbatponder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonmail-bridge GUI missing
Date: Sun, 29 Oct 2023 08:53:06 +0000
Message-ID: <255523.c1784038262@nixpkgs.nixlore.dev>
In-Reply-To: <255523@nixpkgs.nixlore.dev>
References: <255523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255523#issuecomment-1784038262
X-GitHub-Login: adingbatponder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Sorry to be so dim, nix newbie....  but I do not have any such command available with what I have in my config file and the command line output nor in -cli "mode".

1) my config file bit about proton bridge:

 # 28-10-2023 suggested by @phileas@infosec.exchange responding to issue with proton bridge
  # services.gnome.gnome-keyring.enable = true;
  # 28-10-23 from https://www.reddit.com/r/NixOS/comments/vpbqs7/issues_with_getting_protonmailbridge_openrazer/ 
  services.gnome.gnome-keyring.enable = true;
  systemd.user.services.protonmail-bridge = {          
  description = "Protonmail Bridge";          
  enable = true;          
  script = "${pkgs.protonmail-bridge}/bin/protonmail-bridge --noninteractive --log-level info";          
  path = [ pkgs.gnome3.gnome-keyring ]; # HACK: https://github.com/ProtonMail/proton-bridge/issues/176          
  wantedBy = [ "graphical-session.target" ];          
  partOf = [ "graphical-session.target" ];        };


___________________________________________________
2) my command line gives me this:

[---@thinky1:~]$ protonmail-bridge -i
Incorrect Usage: flag provided but not defined: -i

NAME:
   ProtonMailBridge - Proton Mail IMAP and SMTP Bridge

USAGE:
   ProtonMailBridge [global options] command [command options] [arguments...]

COMMANDS:
   help, h  Shows a list of commands or help for one command

GLOBAL OPTIONS:
   --cpu-prof, -p               Generate CPU profile (default: false)
   --mem-prof, -m               Generate memory profile (default: false)
   --log-level value, -l value  Set the log level (one of panic, fatal, error, warn, info, debug)
   --grpc, -g                   Start the gRPC service (default: false)
   --cli, -c                    Start the command line interface (default: false)
   --noninteractive, -n         Start the app in non-interactive mode (default: false)
   --log-imap value             Enable logging of IMAP communications (all|client|server) (may contain decrypted data!)
   --log-smtp                   Enable logging of SMTP communications (may contain decrypted data!) (default: false)
   --help, -h                   show help
FATA[0000] flag provided but not defined: -i            

[----@thinky1:~]$ protonmail-bridge info
INFO[0000] Migrating keychain helper                    
WARN[Oct 29 09:43:30.167] Failed to create lock file; another instance is running 

[-----@thinky1:~]$ protonmail-bridge -c
INFO[0000] Migrating keychain helper                    
WARN[Oct 29 09:44:05.339] Failed to create lock file; another instance is running

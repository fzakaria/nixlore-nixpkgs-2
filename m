From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: Add options to configure daemon
Date: Sun, 27 Feb 2022 09:19:23 +0000
Message-ID: <161492.c1053410699@nixpkgs.nixlore.dev>
In-Reply-To: <161492@nixpkgs.nixlore.dev>
References: <161492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161492#issuecomment-1053410699
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I get following build error:
```
checking for references to /build/ in /nix/store/2jyrcdlfwwgg3rklc4piak3bzayr3cii-opensnitch-1.5.0...
error: the string '{
           "Server":
           {
               "Address":"unix:///tmp/osui.sock",
               "LogFile":"/dev/stdout"
           },
           "DefaultAction": "allow",
           "DefaultDuration": "once",
           "InterceptUnknown": false,
           "ProcMonitorMethod": "ebpf",
           "LogLevel": 2,
           "Firewall": "nftables",
           "Stats": {
               "MaxEvents": 150,
               "MaxStats": 25
           }
       }
       ' is not allowed to refer to a store path (such as '/nix/store/2jyrcdlfwwgg3rklc4piak3bzayr3cii-opensnitch-1.5.0')

       at /home/onny/projects/nixpkgs/nixos/modules/services/security/opensnitch.nix:113:66:

          112|
          113|     services.opensnitch.settings = mapAttrs (_: v: mkDefault v) (builtins.fromJSON (builtins.readFile "${pkgs.opensnitch}/etc/default-config.json"));
             |                                                                  ^
          114|
(use '--show-trace' to show detailed location information)
```
:(

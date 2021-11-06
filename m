From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: update sandboxing mode
Date: Sat, 06 Nov 2021 16:50:45 +0000
Message-ID: <122695.rc744145225@nixpkgs.nixlore.dev>
In-Reply-To: <122695.rc744138373@nixpkgs.nixlore.dev>
References: <122695@nixpkgs.nixlore.dev> <122695.rc744138373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122695#discussion_r744145225
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -541,7 +545,7 @@ in {
>          RuntimeDirectory = "mastodon-web";
>          RuntimeDirectoryMode = "0750";
>          # System Call Filtering
> -        SystemCallFilter = "~" + lib.concatStringsSep " " (systemCallsList ++ [ "@resources" ]);
> +        SystemCallFilter = [ ("~" + lib.concatStringsSep " " (systemCallsList ++ [ "@resources" ])) "@chown" "pipe" "pipe2" ];

Thanks for error found. I created an unnecessary commit for upstream.
In NixOS mastodon-web.service:
```
...
SystemCallFilter=~@cpu-emulation @debug @keyring @ipc @mount @obsolete @privileged @setuid @resources
SystemCallFilter=@chown
SystemCallFilter=pipe
SystemCallFilter=pipe2
...
```
In upstream:
```
...
SystemCallFilter=~@cpu-emulation @debug @keyring @ipc @mount @obsolete @privileged @setuid
SystemCallFilter=@chown
SystemCallFilter=pipe
SystemCallFilter=pipe2
...
```

In upstream missing filter `@resources`.

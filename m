From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFP: Video DownloadHelper Companion App (vdhcoapp)
Date: Wed, 09 Oct 2024 13:01:27 +0000
Message-ID: <112046.c2402266284@nixpkgs.nixlore.dev>
In-Reply-To: <112046@nixpkgs.nixlore.dev>
References: <112046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112046#issuecomment-2402266284
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JJJHolscher i currently have it setup with the following, it works for the most part as far as I can tell. But every 2 weeks roughly i have to do a manual install for some reason. But at least with this its a weird little rare issue, and not a hard requirement after every single nixos-rebuild.

```nix
programs.firefox = {
  enable = true;
  nativeMessagingHosts.packages = with pkgs; [ vdhcoapp ];
};
```

There is alternative ways to do it, in case `vdhcoapp install` does more than just put a native messaging host file into the directory you could just make your system run that install command on every login.

For some examples with context around it check out these commits from my flake:
1. The approach from the codeblock: https://github.com/ToasterUwU/flake/commit/c08cb5b816fe77bb7fd820ffa18e341a9c132ce3
2. The "run on login" approach: https://github.com/ToasterUwU/flake/commit/1d3f6d700fa8e22863ea7b833582d181d3418163

You could also achieve something like that by making use of the [systemd user services](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=systemd.user).

Edit: I removed my vdhcoapp from the system packages, maybe that caused the sometimes not working issue. Regardless I recommend you try the `nativeMessagingHosts.packages` approach first, and only switch if that doesn't work

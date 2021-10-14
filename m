From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/switch-to-configuration: Improve socket and timer handling, clean up, minor fixes, add test
Date: Thu, 14 Oct 2021 20:30:05 +0000
Message-ID: <141192.rc729318346@nixpkgs.nixlore.dev>
In-Reply-To: <141192.patch.4cdbb2d89169@nixpkgs.nixlore.dev>
References: <141192@nixpkgs.nixlore.dev> <141192.patch.4cdbb2d89169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141192#discussion_r729318346
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -460,14 +537,41 @@ sub filterUnits {
> [...]
> +        my $ret = system("@systemd@/bin/systemctl", "restart", "--", @unitsWithoutErrorHandling);
> +
> +        # Print stderr again
> +        open(STDERR, ">&OLDERR");
> +
> +        if ($ret ne 0) {
> +            print STDERR "warning: some sockets failed to restart.\n";
> +            print STDERR "please check your journal and act accordingly.\n";

```suggestion
            print STDERR "warning: Some sockets failed to restart. Please check your journal (journalctl -xe) and act accordingly.\n";
```

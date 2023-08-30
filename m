From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sudo-rs: init at 0.2.0
Date: Wed, 30 Aug 2023 18:53:37 +0000
Message-ID: <252418.c1699679594@nixpkgs.nixlore.dev>
In-Reply-To: <252418@nixpkgs.nixlore.dev>
References: <252418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252418#issuecomment-1699679594
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a quick look, and it looks like `sudo-rs` won't work with NixOS `sudo`
module as it is now, with the fairly-vanilla configuration on my laptop:

```
$ ./sudo id
/etc/sudoers:8:38: expecting '=' but found '
'
root        ALL=(ALL:ALL) SETENV: ALL
                                     ^
/etc/sudoers:11:33: expecting '=' but found '
'
%wheel	ALL=(ALL:ALL)	SETENV: ALL
      	             	           ^
/etc/sudoers:15:9: expected parameter
Defaults:root,%wheel env_keep+=TERMINFO_DIRS
        ^
/etc/sudoers:16:9: expected parameter
Defaults:root,%wheel env_keep+=TERMINFO
        ^
sudo-rs: authentication failed: I'm sorry nicoo. I'm afraid I can't do that
```

I expect this is mostly minor mismatches in acceptable syntax,
but I am absolutely not looking at it tonight.  ;3

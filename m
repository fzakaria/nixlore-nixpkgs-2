From: "jakehamilton" <jakehamilton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamtinkerlaunch: doesn't do anything
Date: Mon, 13 Feb 2023 07:52:07 +0000
Message-ID: <210018.c1427491206@nixpkgs.nixlore.dev>
In-Reply-To: <210018@nixpkgs.nixlore.dev>
References: <210018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210018#issuecomment-1427491206
X-GitHub-Login: jakehamilton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu

I'd just typed out a lengthy reply and then went and looked at the link that STL made when I ran `steamtinkerlaunch compat add` and wouldn't you know it, it was:

```
steamtinkerlaunch -> /nix/store/din63apil6gz78zcfk7icd1kakqp9jj9-steamtinkerlaunch-11.11/bin/.steamtinkerlaunch-wrapped
```

This would explain why dependencies weren't found, the wrapper wasn't being used. I haven't tested (since all my game mods are just the way I like them at the moment and don't want them being blown away), but I'd wager that this fixes the problem. I went one step farther and linked the file from current-system:

```
steamtinkerlaunch -> /run/current-system/sw/bin/steamtinkerlaunch
```

---

For setting things up, I took some notes and have pasted them here: https://gist.github.com/jakehamilton/632edeb9d170a2aedc9984a0363523d3

I recommend running Steam from the terminal and checking the logs there. That is how I noticed that I needed to set `SKIPINTDEPCHECK` in the global config for STL (the errors only appeared when run under Steam).

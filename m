From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: default to speech synthesis enabled
Date: Sat, 14 Oct 2023 13:31:02 +0000
Message-ID: <259534.c1762904991@nixpkgs.nixlore.dev>
In-Reply-To: <259534@nixpkgs.nixlore.dev>
References: <259534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259534#issuecomment-1762904991
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's a trade-off, really.

A really bad one which costs us 0.7 GB of extra storage.

without:
```
 ➜ nix path-info -hS $(which firefox)
/nix/store/n5vdac59hffc8bvsy0yjbg4h61rp3349-firefox-bin-118.0.1    2.1G
```

with:
```
 ➜ nix path-info -hS $(which firefox)
/nix/store/36gd5ak5kzj99fla99mbnsw1bwja2820-firefox-bin-118.0.1    2.8G
```

Which is mostly caused by mbrola-voices as analyzed already. We are installing all voices available. For example Arch Linux by default doesn't use mbrola for speech-dispatcher and then if you want to us mbrola you need to install the voices you are interested in manually. 

We should really split up mbrola-voices at least into one package per language and then make it configurable. Maybe depended on the configured locale.

The current trade off is not acceptable, 25% of the closure size is used by an optional feature which not a majority of the users are using.

> The interesting question is what Mozilla does to control the closure size.

They made this an optional feature people can opt in. Other distros are doing similar things by marking speech-dispatcher as optional and the message in firefox tells you, if you want to use that feature, install speech-dispatcher.

> We shouldn't turn this off by default because it quite literally an accessibility, that my thought process at least.

All accessibility features I can think of right now are turned off by default. Be it the narrator on Windows, bigger text, high contrast, etc because if you are not depended on them they are distracting.

---


This also increases the closure size of anyone using that wrapper like thunderbird.

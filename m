From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] brscan5: init at 1.2.6-0
Date: Wed, 26 May 2021 00:05:06 +0000
Message-ID: <123426.c848357837@nixpkgs.nixlore.dev>
In-Reply-To: <123426@nixpkgs.nixlore.dev>
References: <123426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123426#issuecomment-848357837
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, changing my spec for a brscan5 supported model (`model = "ADS-1200"`), as expected, I observed the following change:

```bash
$ cat /etc/opt/brother/scanner/brscan5/brsanenetdevice.cfg 
DEVICE=livingRoom , "ADS-1200" , 0x4f9:0x459 , NODENAME=BRW0080927AFBCE
```

Note how the `Unknown` cell was changed to `0x4f9:0x459 `.

I still observe the `scanimage` segfault however:

```bash
$ scanimage -L
Segmentation fault (core dumped)
```

Will have to investigate this. Maybe I need to restart?

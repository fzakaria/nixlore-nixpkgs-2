From: "Sorixelle" <Sorixelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam does not run anymore
Date: Sat, 19 Sep 2020 07:43:06 +0000
Message-ID: <97234.c695179213@nixpkgs.nixlore.dev>
In-Reply-To: <97234@nixpkgs.nixlore.dev>
References: <97234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97234#issuecomment-695179213
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a bug in buildFHSUserEnvBubblewrap. Running Steam with `bash -x steam` to get some debugging info on the wrapper script, `auto_mounts` ends up being set to the following value:

```
auto_mounts=' --bind /boot /boot --bind /home /home --bind /lost+found /lost+found --bind /opt /opt --bind /root /root --bind /run /run --bind /srv /srv --bind /sys /sys --bind /System Volume Information /System Volume Information --bind /tmp /tmp --bind /var /var'
```

My guess is that because the folder name has spaces in it, and it's not being quoted, those spaces are messing up the arguments to bwrap.

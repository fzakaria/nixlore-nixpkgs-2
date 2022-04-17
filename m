From: "rytec-nl" <rytec-nl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Sun, 17 Apr 2022 21:28:43 +0000
Message-ID: <153072.c1100952150@nixpkgs.nixlore.dev>
In-Reply-To: <153072@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#issuecomment-1100952150
X-GitHub-Login: rytec-nl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a quick look at it and found an issue that `/etc/NX/nxserver` should not be a symlink. That causes an error like `everyone has write access to file` or something like that. Changing it now makes it show an error in the nxserver logs, but it seems its related to #42117 as it fails on the same assert:
```
/nix/store/yx5zifiwsc7zbd54zs7l8i4a6nrrg6wf-wrapper.c:195: main: Assertion `!(st.st_mode & S_ISUID) || (st.st_uid == geteuid())' failed.
```

I will look into it some more when I have more time available.

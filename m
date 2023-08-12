From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dockerTools.mergeImages` fails during `cp -R --no-clobber inputs/*/* image/`
Date: Sat, 12 Aug 2023 13:39:02 +0000
Message-ID: <248616.c1675920873@nixpkgs.nixlore.dev>
In-Reply-To: <248616@nixpkgs.nixlore.dev>
References: <248616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248616#issuecomment-1675920873
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MaxDaten Thank you for reporting this. I’ll try to replicate this locally.

The lines
```
merge-docker-images> cp: not replacing 'image/manifest.json'
merge-docker-images> cp: not replacing 'image/repositories'
```

do not look like errors to me. It looks like `cp` is informing that those files already exist in the output and thus are skipped (--no-clobber). However, if the build is failing there’s something going wrong.

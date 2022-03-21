From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSUserEnv: fix error when share/glib-2.0/schemas is a link
Date: Mon, 21 Mar 2022 11:40:39 +0000
Message-ID: <164420.c1073792779@nixpkgs.nixlore.dev>
In-Reply-To: <164420@nixpkgs.nixlore.dev>
References: <164420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164420#issuecomment-1073792779
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin thanks for running that.  I pushed it again with what should be a fix for steam, etc.

One thing that bothers me about this implementation is all of these:

```
ln -fs $target/* $out/share/glib-2.0
ln -fs $d/glib-2.0/schemas/*.xml $out/share/glib-2.0/schemas
ln -fs $d/glib-2.0/schemas/*.gschema.override $out/share/glib-2.0/schemas
```

When nothing matches the wildcard they'll create a symlink in cwd.  It seems like there should be a better way to create 0..many symlinks, but the best I could come up with was a for loop over the wildcard, which is more verbose and still depends on nullglob.  In any case it doesn't seem to break anything.

From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Excessively long environment variables in kde plasma
Date: Tue, 13 Jan 2026 03:11:54 +0000
Message-ID: <126590.c3741634437@nixpkgs.nixlore.dev>
In-Reply-To: <126590@nixpkgs.nixlore.dev>
References: <126590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126590#issuecomment-3741634437
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace

```
cp -r $DIR/. $out/share/
chmod -R u+w $out/share
```

with just

```
${prev.lib.getExe prev.lndir} -silent "$DIR" $out
```

to save some space and build-time I/O (this is essentially what `symlinkJoin` does).

---

There are still some minor improvements that could be made to this hack (and it is still a hack, IMO), but it does indeed make certain behaviors in Plasma way faster, especially on first boot. I thought I was crazy with how much lag there was.

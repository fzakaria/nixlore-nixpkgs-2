From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Wed, 02 Feb 2022 17:42:10 +0000
Message-ID: <122420.c1028189635@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-1028189635
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LionsAd Response from maintainers:

I am not sure why you think that you are no longer accessing fidp, you still
do, just in a slightly different way.

Let me propose a different solution: on macOS there is 'd_seekoff' in struct
dirent. As already discussed that dirent field is apparently unused (zero) by
macOS. So what about filling this dirent field (early, on driver level, not on
server/controller level [9p.c]) with telldir() for macOS, then you have the
same info as other systems provide with dirent field 'd_off' later on.

Then you can add an inline helper function or a macro to deal with macOS vs.
RoW, e.g.:

```
inline
off_t qemu_dirent_off(struct dirent *dent)
{
#ifdef CONFIG_DARWIN
    return dent->d_seekoff;
#else
    return dent->d_off;
#endif
}
```

And in 9p.c at all locations where dent->d_off is currently accessed, you
would just use that helper instead.

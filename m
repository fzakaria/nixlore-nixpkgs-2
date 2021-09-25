From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] resholve: 0.6.0 -> 0.6.6, add resholveScript* fns
Date: Sat, 25 Sep 2021 18:40:19 +0000
Message-ID: <139253.c927165793@nixpkgs.nixlore.dev>
In-Reply-To: <139253@nixpkgs.nixlore.dev>
References: <139253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139253#issuecomment-927165793
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof. Thanks for pulling on this thread--it flushed out a few inconsistencies here (which is frustrating, since this exactly what I'm hoping to avoid by not fully-duplicating documentation until I can get it single-sourced...)

From your previous post:
> I still can't figure out what the `xargs = [ "ls" ];` does.

And from this one:
> reading that I'm guessing that the line `"$LS" = [ "exa" ];` means ignore the error for the variable `$LS` that part is clear. reading from the doc, perhaps the second part means that you ignore it when it's used like `$LS exa` ? This is the part that doesn't make sense, I couldn't figure out why you would write such a command.

Both of these forms are syntactically valid but unimplemented. They leaked into the examples from tentative syntax forms that are commented out in the manpage source.
(long story:
I was having trouble settling on a CLI API. One way I sorted out my thoughts was by writing a manpage that included all of the options I imagined it gaining over the next few years to make sure there was conceptual/grammatical room. Then I came back and commented out what wasn't implemented, but obviously missed some forms in the examples :/)

> then the `"." = [ "$HOME" ];` would mean ignore the `.` path relative to `$HOME` ?

If I'm reading you right, this is roughly correct. Technically, it's just telling resholve not to object to `$HOME` in this argument, without regard for whether it is the whole path, a prefix, in the middle, or a suffix.

Also, there's another good catch here. I missed updating the `"."` form here to track API changes that did get updated in the manpage. resholve now internally normalizes instances of `.` to `source`, so `"source" = [ "$HOME" ];` or `source = [ "$HOME" ];` are now the only sensical forms here.

I was wrapping up a bug-fix when you posted this, so I went ahead and made these doc fixes and and included them in the push.

From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Thu, 27 Jan 2022 22:08:03 +0000
Message-ID: <122420.c1023682105@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-1023682105
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the reason why telldir(3) crashes is because per the DARWIN / BSD docs the result is only valid for the current opendir() session, but here it is used to essentially interrupt the directory traversal.
> 
> The patch is otherwise correct that d_off should be the same as telldir().
> 
> However the original d_off code is depending on a side effect:
> 
> ```
> 
> d_off  The value returned in d_off is the same as would be
>               returned by calling telldir(3) at the current position in
>               the directory stream.  Be aware that despite its type and
>               name, the d_off field is seldom any kind of directory
>               offset on modern filesystems.  Applications should treat
>               this field as an opaque value, making no assumptions about
>               its contents; see also telldir(3).
> ```
> 
> so that this still works correctly is ~pure luck~ based on that Linux has immutable hashes for each offset, while it’s a pointer on Darwin.
> 
> I think the first part should be to refactor that - because, given how the whole buffer is read into memory at once anyway on Darwin, it might be moot to store the location and close it in between anyway.
> 
> I think the best would be from intuition to just readdir_r with custom supplied buffer and just keep the buffer around - in which case telldir() should remain valid.
> 
> But refactoring that generically is given these limitations probably a necessary pre-step that fortunately can be independently reviewed and committed.
> 
> Edit:
> 
> looking at this some more all that might be needed is to remove the line that removes the d_off from being incremented on DARWIN in Synth.
> 
> I believe this was made in error.
> 
> Also while DARWIN has a SINGLE USE for Offsets, which might or not might bite us - replacing d_off with telldir should always be okay and it seems the buffer is already kept around.

Clarifying question -- where did you come down on this in the end? I haven't made any additional changes based on this comment beyond what was in your patch underneath. @LionsAd

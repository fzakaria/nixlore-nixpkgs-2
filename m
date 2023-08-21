From: "requaos" <requaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AppImages can't get past `tauri-utils`' check
Date: Mon, 21 Aug 2023 19:23:50 +0000
Message-ID: <200955.c1686910480@nixpkgs.nixlore.dev>
In-Reply-To: <200955@nixpkgs.nixlore.dev>
References: <200955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200955#issuecomment-1686910480
X-GitHub-Login: requaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Falling down the `PR_SET_MM_EXE_FILE` rabbit hole for `LD_PRELOAD` on this: [LD_PRELOAD Blog writeup](https://www.secureideas.com/blog/2021/ldpreload-runcode.html) and finally getting to [the code](https://github.com/ProfessionallyEvil/LD_PRELOAD-run-at-load-time)

I have wrapped the extracted binary from the appimage container using this and am currently failing to "unmap existing executable memory areas" as stated here: [prctl man page](https://man7.org/linux/man-pages/man2/prctl.2.html)

> To change the symbolic link, one needs to unmap all existing executable memory areas, including those created by the kernel itself (for example the kernel usually creates at least one executable memory area for the ELF .text section).

Despite this whole exercise making me feel like a genuine hackerman, I am unable to make it function. Even if it did work this abstraction is brittle and untenable. Arbitrary reliance on the `/proc` tree in linux for "security" seems odd.

Maybe some fancy `bubblewrap`, docker image repackaging or suid mount tricks can overcome this blocker.

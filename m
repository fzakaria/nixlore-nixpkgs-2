From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsStatic` shouldn't imply musl.
Date: Mon, 17 Oct 2022 03:10:09 +0000
Message-ID: <196329.c1280215829@nixpkgs.nixlore.dev>
In-Reply-To: <196329@nixpkgs.nixlore.dev>
References: <196329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196329#issuecomment-1280215829
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that static linking the glibc can lead to various weird bugs and is generally discouraged, see https://stackoverflow.com/a/57478728, and look through the [libc manual](https://www.gnu.org/software/libc/manual/html_mono/libc.html) for "statically link" and "static link". The wiki also has a [FAQ](https://sourceware.org/glibc/wiki/FAQ#Even_statically_linked_programs_need_some_shared_libraries_which_is_not_acceptable_for_me.__What_can_I_do.3F) about this.

musl seems a better choice for static linking.

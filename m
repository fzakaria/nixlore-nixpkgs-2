From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nut: nut-scanner can't find dynamic libraries at runtime
Date: Mon, 29 Jun 2020 07:40:34 +0000
Message-ID: <91730.c650989195@nixpkgs.nixlore.dev>
In-Reply-To: <91730@nixpkgs.nixlore.dev>
References: <91730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91730#issuecomment-650989195
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I quickly googled for `lt_dlopen`, and found http://doc.gnu-darwin.org/autobook/autobook_165.html, which seems to suggest it honors `LTDL_LIBRARY_PATH`.

However, setting `{LTDL,LD}_LIBRARY_PATH` in a wrapper is discouraged, as it propagates through to binaries executed by the wrapped binary.

As we build from source here, any chance we could get the build system to add these paths to the binaries' `RUNPATH`?
Otherwise, you probbaly should use patchelf to do that, instead of wrapping.

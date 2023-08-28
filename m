From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: diffoscope
Date: Mon, 28 Aug 2023 22:08:16 +0000
Message-ID: <252045.c1696493402@nixpkgs.nixlore.dev>
In-Reply-To: <252045@nixpkgs.nixlore.dev>
References: <252045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252045#issuecomment-1696493402
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a known issue from staging fallout. I am on vacations though, so I
hope other maintainers will be able to take a look.

It is suspected to be buried in the file binary upgrade.

Le mar. 29 août 2023 à 00:57, Andrew Marshall ***@***.***> a
écrit :

> Steps To Reproduce
>
> Steps to reproduce the behavior:
>
>    1. nix-build -A diffoscope (on x86_64-linux, at least)
>
> Build log
>
> =================================== FAILURES ===================================
> _____________________________ test_nested_symlink ______________________________
>
> nested_differences = [<Difference file list -- file list []>, <Difference filetype from file(1) -- filetype from file(1) []>, <Difference dir/link -- dir/link []>, <Difference dir/text -- dir/text []>]
>
>     @skip_unless_tools_exist("cpio")
>     @skip_unless_tool_is_at_least("dumpimage", dumpimage_version, "2021.01")
>     @skip_unless_tools_exist("fdtdump")
>     def test_nested_symlink(nested_differences):
> >       assert nested_differences[1].source1 == "dir/link"
> E       AssertionError: assert 'filetype from file(1)' == 'dir/link'
> E         - dir/link
> E         + filetype from file(1)
>
> tests/comparators/test_fit.py:128: AssertionError
> _________________________ test_nested_compressed_files _________________________
>
> nested_differences = [<Difference file list -- file list []>, <Difference filetype from file(1) -- filetype from file(1) []>, <Difference dir/link -- dir/link []>, <Difference dir/text -- dir/text []>]
>
>     @skip_unless_tools_exist("cpio")
>     @skip_unless_tool_is_at_least("dumpimage", dumpimage_version, "2021.01")
>     @skip_unless_tools_exist("fdtdump")
>     def test_nested_compressed_files(nested_differences):
> >       assert nested_differences[2].source1 == "dir/text"
> E       AssertionError: assert 'dir/link' == 'dir/text'
> E         - dir/text
> E         + dir/link
>
> Additional context
>
> https://hydra.nixos.org/build/232823318
> Notify maintainers
>
> @dezgeg <https://github.com/dezgeg> @danielfullmer
> <https://github.com/danielfullmer> @RaitoBezarius
> <https://github.com/RaitoBezarius>
> Metadata
>
> n/a, see Hydra.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/252045>, or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRAMM6P3DND5ZHYGYGTXXUH3FANCNFSM6AAAAAA4CAWGFA>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>

From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-slicer: 2.2.54.2 -> 2.3.55.2
Date: Fri, 20 Nov 2020 19:56:55 +0000
Message-ID: <103769.c731378073@nixpkgs.nixlore.dev>
In-Reply-To: <103769@nixpkgs.nixlore.dev>
References: <103769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103769#issuecomment-731378073
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I strace-d it and it looks like it fails to load some svgs
```
[pid 24336] stat("/nix/store/c441azxfam0hn5nis0nf4bfh4icvmsrk-super-slicer-2.3.55.1/share/SuperSlicer/icons/white/notification_close.svg", 0x7ffefcbeb600) = -1 ENOENT (No such file or directory)
[pid 24336] stat("/nix/store/c441azxfam0hn5nis0nf4bfh4icvmsrk-super-slicer-2.3.55.1/share/SuperSlicer/icons/white/notification_close_hover.svg", 0x7ffefcbeb600) = -1 ENOENT (No such file or directory)
[pid 24336] stat("/nix/store/c441azxfam0hn5nis0nf4bfh4icvmsrk-super-slicer-2.3.55.1/share/SuperSlicer/icons/white/notification_minimalize.svg", 0x7ffefcbeb600) = -1 ENOENT (No such file or directory)
[pid 24336] stat("/nix/store/c441azxfam0hn5nis0nf4bfh4icvmsrk-super-slicer-2.3.55.1/share/SuperSlicer/icons/white/notification_minimalize_hover.svg", 0x7ffefcbeb600) = -1 ENOENT (No such file or directory)
[pid 24336] stat("/nix/store/c441azxfam0hn5nis0nf4bfh4icvmsrk-super-slicer-2.3.55.1/share/SuperSlicer/icons/white/notification_warning.svg", 0x7ffefcbeb600) = -1 ENOENT (No such file or directory)
[pid 24336] stat("/nix/store/c441azxfam0hn5nis0nf4bfh4icvmsrk-super-slicer-2.3.55.1/share/SuperSlicer/icons/white/notification_error.svg", 0x7ffefcbeb600) = -1 ENOENT (No such file or directory)
[pid 24336] stat("/nix/store/c441azxfam0hn5nis0nf4bfh4icvmsrk-super-slicer-2.3.55.1/share/SuperSlicer/icons/white/notification_eject_sd.svg", 0x7ffefcbeb600) = -1 ENOENT (No such file or directory)
[pid 24336] stat("/nix/store/c441azxfam0hn5nis0nf4bfh4icvmsrk-super-slicer-2.3.55.1/share/SuperSlicer/icons/white/notification_eject_sd_hover.svg", 0x7ffefcbeb600) = -1 ENOENT (No such file or directory)
```
coredump kinda shows the same
```
#0  0x0000000000f02e78 in Slic3r::GUI::GLTexture::load_from_svg_files_as_sprites_array(std::vector<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::allocator<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > > > const&, std::vector<std::pair<int, bool>, std::allocator<std::pair<int, bool> > > const&, unsigned int, bool) ()
```

From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox and thunderbird can't load libcanberra at runtime
Date: Fri, 10 Dec 2021 13:19:34 +0000
Message-ID: <149672.c990967826@nixpkgs.nixlore.dev>
In-Reply-To: <149672@nixpkgs.nixlore.dev>
References: <149672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149672#issuecomment-990967826
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are correct. https://searchfox.org/mozilla-central/rev/dfc0dea63a16b73078a46b6ae49b2a626b8c11b5/widget/gtk/nsSound.cpp#158

It probably should be added to the wrapper. https://github.com/NixOS/nixpkgs/blob/e817802236920008e46b6493b08200026157fef9/pkgs/applications/networking/browsers/firefox/wrapper.nix#L66-L77

It seems `libcanberra-gtk3` is pulled in by `gtk_modules`. Not sure what it is doing or if it is needed but adding `libcanberra` to `libs` should address `libcanberra = PR_LoadLibrary("libcanberra.so.0");`.

On another note, there ought to be a tool that searches Firefox's source code for all runtime shenanigans. Also the wrapper should probably be expanded so that overriding packages into `libs` is possible.

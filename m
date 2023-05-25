From: "aadcg" <aadcg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_nyxt_2.2.4_=E2=86=92_3-pre-release-3?=
Date: Thu, 25 May 2023 08:47:23 +0000
Message-ID: <217888.c1562523130@nixpkgs.nixlore.dev>
In-Reply-To: <217888@nixpkgs.nixlore.dev>
References: <217888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217888#issuecomment-1562523130
X-GitHub-Login: aadcg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what's the difference between nyxt/gtk-application and nyxt/gi-gtk-application

GI stands for GObject Introspection. They're similar, but `gi-gtk-application` should be used.

> I wonder if using sb-ext:save-lisp-and-die instead of asdf:make is the reason, though I can't get asdf:make to work with nix

Could you explain why it doesn't work with `asdf:make`?

> it seems like it tries to recomplie nyxt, but fails 

It does seem like it. But I don't understand why this is being done. The package definition should be able to generate the Nyxt binary, and then invoking `nyxt` should just work. It seems that, in the way you're packaging Nyxt, calling `nyxt` triggers re-compiling CL systems. It may be because it sees that the modification date of `/nix/store/y7khybvbxy61jghhzqmqcjgbl7w90nkg-source/nyxt.asd` is newer than the modification date of other source library files it depends on.

I'm wildly trying to shoot in the dark, sorry! Probably I'm not making much sense.

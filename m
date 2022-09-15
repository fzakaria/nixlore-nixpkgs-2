From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome files "trash:///" Operation not supported
Date: Thu, 15 Sep 2022 17:50:16 +0000
Message-ID: <140860.c1248418631@nixpkgs.nixlore.dev>
In-Reply-To: <140860@nixpkgs.nixlore.dev>
References: <140860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140860#issuecomment-1248418631
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@simoneruffini 

1. the tool runs `g_file_trash` https://github.com/GNOME/glib/blob/d37beda25e5d7b93c06e214f967b5cb5254e535f/gio/gio-tool-trash.c#L269
2. which calls the trash virtual method: https://github.com/GNOME/glib/blob/d37beda25e5d7b93c06e214f967b5cb5254e535f/gio/gfile.c#L4454
3. I have not looked into details how [Glib’s GVfs](https://github.com/zsx/glib/blob/af653f2c2de13fa6f8cd154b121201d50ec6b695/gio/gvfs.c#L228) (not to be confused with the GVfs project, which ships [another `GFile` implementation](https://github.com/GNOME/gvfs/blob/ffcd0427c903d5f00d2ffcbc726c7ee5964aa9f1/client/gdaemonfile.c#L56-L58)) chooses the implementation but if it chooses `GLocalFile`, it looks like that one at least seems to move the file to trash directory by itself: https://github.com/GNOME/glib/blob/d37beda25e5d7b93c06e214f967b5cb5254e535f/gio/glocalfile.c#L3022

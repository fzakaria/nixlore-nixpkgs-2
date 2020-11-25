From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium via ozone/wayland can not play videos
Date: Wed, 25 Nov 2020 12:40:38 +0000
Message-ID: <104885.c733682860@nixpkgs.nixlore.dev>
In-Reply-To: <104885@nixpkgs.nixlore.dev>
References: <104885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104885#issuecomment-733682860
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm aware of this issue but I'm not sure if this is due to our packaging or an upstream issue.
Do you know if playing videos is supposed to work with both `use_x11` and `use_ozone` (e.g. if it works with Google Chrome or on other distributions)?

I know that at least VA-API isn't implemented for Ozone/Wayland yet but software playback is probably supposed to work (though I don't know anything about that and Ozone/Wayland is still experimental). 

The following error message is potentially interesting in this regard:
```
[9017:13:1125/115347.527278:ERROR:client_native_pixmap_dmabuf.cc(252)] Failed to mmap dmabuf: Permission denied (13)
```

(IIRC I got a "not implemented" error from `client_native_pixmap_dmabuf.cc` when I tested it.)

From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Fri, 02 Oct 2020 20:52:14 +0000
Message-ID: <98316.c702952205@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-702952205
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No. Perhaps we should hard code /etc/ here: gitlab.gnome.org/GNOME/gdm/blob/265b152f7a861946e0281e681bb02341b06af1a2/meson.build#L203 while the current sysconfdir is used for installing those files.

I think ideally we would need to create a patch to add a `sysconfdir_install` Meson option like jtojnar said. I'm not too familiar with Meson but adding it looked rather not trivial to me :-(.

I worked around it with [this](https://github.com/pbogdan/nixpkgs/commit/42a09f063165f1173fcce3bb301ce455b3b4cc52#diff-5bfd5b604bdcddab3f170e85e3a2f7cdR121-R129) without touching the Meson side of things but I don't think that's something we really want to be doing...

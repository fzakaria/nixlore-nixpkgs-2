From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrbk: Use sudo or doas based on configuration
Date: Mon, 24 Oct 2022 14:47:18 +0000
Message-ID: <191974.c1289153155@nixpkgs.nixlore.dev>
In-Reply-To: <191974@nixpkgs.nixlore.dev>
References: <191974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191974#issuecomment-1289153155
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > the existing module is designed so that you can set you set another backend than btrfs-progs-sudo (see the function addDefaults) so this should not fail when neither sudo nor doas are set (but possibly it should check that the backend option is set by the user)
> 
> btrbk needs a suid tool like sudo or doas, since the systemd service runs as a dedicated non-root user. And the module needs a dedicated btrbk user because otherwise the sshAccess part could not be implemented sensibly.
> 
> > The diff itself LGTM. I'm still not sure if this approach is general enough since there are maybe more SUID wrappers. Would be better to also have reviews from others.
> 
> As of now btrbk only supports sudo and doas: https://github.com/digint/btrbk/blob/master/btrbk#L328

technically btrbk provides a version of btrfs-progs that can be made setuid root instead of using sudo and doas. I see no reason to forbid this use case.

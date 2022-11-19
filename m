From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrbk: Use sudo or doas based on configuration
Date: Sat, 19 Nov 2022 23:05:59 +0000
Message-ID: <191974.c1320988888@nixpkgs.nixlore.dev>
In-Reply-To: <191974@nixpkgs.nixlore.dev>
References: <191974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191974#issuecomment-1320988888
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > > the existing module is designed so that you can set you set another backend than btrfs-progs-sudo (see the function addDefaults) so this should not fail when neither sudo nor doas are set (but possibly it should check that the backend option is set by the user)
> > > > 
> > > > 
> > > > btrbk needs a suid tool like sudo or doas, since the systemd service runs as a dedicated non-root user. And the module needs a dedicated btrbk user because otherwise the sshAccess part could not be implemented sensibly.
> > > > > The diff itself LGTM. I'm still not sure if this approach is general enough since there are maybe more SUID wrappers. Would be better to also have reviews from others.
> > > > 
> > > > 
> > > > As of now btrbk only supports sudo and doas: https://github.com/digint/btrbk/blob/master/btrbk#L328
> > > 
> > > 
> > > technically btrbk provides a version of btrfs-progs that can be made setuid root instead of using sudo and doas. I see no reason to forbid this use case.
> > 
> > 
> > I'm not sure why one would have suid versions of fs management tools without being concerned about security, but such suid versions would need to sit in /run/wrappers, which in turn would mean every path to the tools would need to be switched to /run/wrappers if a user so chooses. Also then we'd need a suid version of mkdir and readlink as well for this module to still work as before, if neither sudo or doas can be used (which would be extra concerning as well). All of which I think goes a little above and beyond this pull request.
> 
> I don't ask you to implement support for this setuid backend, just to leave the possibility for people to use the module this way (and provide the missing bits like the setuid wrapper themselves). Modules that do nearly the right thing except that they are not flexible enough are quite frustrating. (see rfc 42 or the last fixup to the btrbk module #196617 for examples).

You say you don't ask me to implement support, but somehow you expect me to pave the way for a use-case that neither of us knows the details to. And I honestly am not able to see how to fulfill that expectation without actually implementing the support and then deleting half of it, so someone in the future with that use case can figure that half out for themselves again.

Maybe we could fix the issue at hand first, namely that this module and thus backups do just silently break if sudo isn't enabled, instead of brewing up some sort of every-purpose-and-their-grandma solution. I am surely not the only one that uses doas and btrbk and hadn't noticed for weeks that backups weren't working.

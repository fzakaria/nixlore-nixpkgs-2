From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitea doesn't work for user other than `gitea`
Date: Tue, 22 Nov 2022 09:07:31 +0000
Message-ID: <201672.c1323334035@nixpkgs.nixlore.dev>
In-Reply-To: <201672@nixpkgs.nixlore.dev>
References: <201672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201672#issuecomment-1323334035
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I want the urls to my git repositories to be `git@<domain>:<user>/<repo>`

> the user is exposed in the ssh URLs

makes sense

still, you will have to configure this manually
because "all services work like this" (services are isolated by system users)

simple: `services.gitea.user = "git";` etc

complex: find a way to alias the virtual user "git" to the internal user "gitea"

https://askubuntu.com/a/1211837/877276

> have a single user serve as a redirector based on SSH key. This is how source control repositories that use SSH typically work.
>
> Lets call the user me. Everyone will use this alias.
>
> ```
> ssh me@ip_address
> ```
>
> Now the user me has all of users public keys in their ~/.ssh/authorized_keys.
>
> ```
> command="sudo -i -u user-mapped-to-key" ssh-rsa key
> ```
>
> You will need to make the user me have the ability to sudo as the other users and you will need to manage me authorized keys file.
>
> Anyway I haven't tested this but in theory something like this should work.

https://serverfault.com/a/570736/499621

> if using ssh key files is let everyone login as user site but with their own keys, then in the authorized_keys file add the following to the start of each different key line:
>
> ```
> environment="SITEID=site123" ssh-rsa AAAAB3NzaC
> environment="SITEID=site111" ssh-rsa AAAAJ2Oqka
> ```
>
> that way they will still all have different site id's

https://superuser.com/questions/1727382/dis-advantages-of-using-generic-git-user-for-ssh-based-access

> typically, the "git@" user isn't just used by itself but together with a "smart" backend such as Gitolite (or Gitea/Gogs/GitLab), which applies different access levels depending on which SSH key was used (via command=".." tricks in the authorized_keys file).

https://github.com/go-gitea/gitea/issues/3631
https://github.com/go-gitea/gitea/issues/8955
https://docs.gitea.io/en-us/authentication/
https://wiki.archlinux.org/title/Gitea#Enable_SSH_Support
https://git-scm.com/book/ms/v2/Git-on-the-Server-Setting-Up-the-Server
https://dmitrybogomolov.github.io/notes/content/ssh-setup

happy reading ^^
feel free to share your results

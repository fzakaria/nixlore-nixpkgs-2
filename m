From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prowlarr service: allow setting user and group
Date: Fri, 14 Jul 2023 12:44:37 +0000
Message-ID: <236428.c1635811824@nixpkgs.nixlore.dev>
In-Reply-To: <236428@nixpkgs.nixlore.dev>
References: <236428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236428#issuecomment-1635811824
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > In general, we should avoid static users/groups and use `DynamicUser` if possible.
> 
> That doesn't work for services that share data and leaves the files with undescriptive owner/group behind when the service stops. Chowning thousands of files is also not particular fast.

I was thinking the files can be owned by a DynamicUser, but have group rwX perms, and then sharing can be done via group membership instead of shared UID. No chowning needed. Thoughts?

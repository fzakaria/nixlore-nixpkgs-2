From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: fix hook-tmpl patch
Date: Fri, 15 Jul 2022 19:43:18 +0000
Message-ID: <181299.c1185852553@nixpkgs.nixlore.dev>
In-Reply-To: <181299@nixpkgs.nixlore.dev>
References: <181299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181299#issuecomment-1185852553
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the installed hook won't be an platform-independent script anymore (probably ok)

I don't see an issue with this either, no point in optimizing for the minority of cases where you copy an entire repo to a new system and don't want to reinstall the hooks. (Side note, this is only because of the replaced references to Node and such, right? Since pre-commit is a Python script after all...)

> pre-commit may be garbage collected

I'm not sure if preferring the copy in the PATH, and falling back to the store path (plus adding a GC root) is the best solution, honestly. This would make it so the user would have to reinstall the hooks whenever pre-commit is updated (and they want to use the update, that is). It would also add inconsistencies if they have different versions between PATH and the hardcoded version in the hook, and want to use the latter over the former.

I don't know what would be a better solution (that doesn't add extra complexity), though. 😕

Thoughts? (cc @chriswarbo, who initially raised this issue.)

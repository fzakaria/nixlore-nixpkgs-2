From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add ensureRoles option to ensureUsers
Date: Fri, 01 Sep 2023 13:45:37 +0000
Message-ID: <252071.c1702774844@nixpkgs.nixlore.dev>
In-Reply-To: <252071@nixpkgs.nixlore.dev>
References: <252071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252071#issuecomment-1702774844
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Aren't users and roles the same thing in postgres?
- Is this a declarative relation, or an imperative operation that copies permissions? In the latter case, we can't make a declarative option for it.
- It should remove declaratively specified roles when they are removed from the configuration. This implies extra state, that would best be tracked on the NixOS host or in the database. See also the discussion at...
- ... possible duplicate: https://github.com/NixOS/nixpkgs/pull/203474

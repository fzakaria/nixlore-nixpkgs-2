From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minio: declarative creation of buckets/groups/policies/users (#89559)
Date: Tue, 13 Dec 2022 03:07:10 +0000
Message-ID: <164235.c1347682474@nixpkgs.nixlore.dev>
In-Reply-To: <164235@nixpkgs.nixlore.dev>
References: <164235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164235#issuecomment-1347682474
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bucket will remain mutable, though. Since you use imperative commands to create buckets this implies that you can later issue more commands imperatively to undo/alter these buckets and make your configuration deviate from reality.

It boils down to `minio` storing state every time you issue a command to create a bucket. `nginx` has no stored state for each virtual host... just configuration.

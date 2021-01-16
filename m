From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdu: 2.3.0 -> 3.0.0
Date: Sat, 16 Jan 2021 10:16:05 +0000
Message-ID: <109491.c761539063@nixpkgs.nixlore.dev>
In-Reply-To: <109491@nixpkgs.nixlore.dev>
References: <109491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109491#issuecomment-761539063
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps we could set the time to the current day or add a timestamp and set User to Nix Build System or so.

Time would need to be fixed value (i.e. SOURCE_DATE_EPOCH or similar) otherwise it's an impurity.

As neither of them are necessary or provide useful information I don't see that we need to set them.

> Looks like that the tests could pass by replacing `development` with the current version.

I don't think we should bother with this as it doesn't seem like it is meant to be run by downstream packagers and the tests still don't work on some platforms anyway. If the quick releases by upstream continue we'd likely need to keep adjusting it as well.
